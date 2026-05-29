
 class TicketsController < ApplicationController

  before_action :authenticate_user!

  def index

    # SUPPORT STAFF
    if current_user.role == "support"

      @tickets = Ticket.where(
        assigned_to: current_user.id
      )

    # CUSTOMER
    else

      @tickets = current_user.tickets

    end

    # SEARCH
    if params[:search].present?

      @tickets = @tickets.where(
        "title LIKE ?",
        "%#{params[:search]}%"
      )

    end

    # FILTER BY STATUS
    if params[:status].present?

      @tickets = @tickets.where(
        status: params[:status]
      )

    end

    # FILTER BY PRIORITY
    if params[:priority].present?

      @tickets = @tickets.where(
        priority: params[:priority]
      )

    end

    # PAGINATION
    @tickets = @tickets
                  .order(created_at: :desc)
                  .page(params[:page])
                  .per(5)

  end

  def show

    if current_user.role == "support"

      @ticket = Ticket.find_by!(
        id: params[:id],
        assigned_to: current_user.id
      )

    else

      @ticket = current_user.tickets.find(
        params[:id]
      )

    end

    # MARK COMMENTS AS READ
    @ticket.comments
           .where(read: false)
           .where.not(user_id: current_user.id)
           .update_all(read: true)

  end

  def new

    @ticket = Ticket.new

  end

  def create

    @ticket = current_user.tickets.build(
      ticket_params
    )

    # CUSTOMER DEFAULT STATUS
    if current_user.customer?

      @ticket.status = "Open"

    end

    # AUTO ASSIGN SUPPORT USER
    if current_user.customer?

      support_user = User.find_by(
        role: "support"
      )

      @ticket.assigned_to = support_user.id if support_user

    end

    if @ticket.save

      redirect_to tickets_path,
                  notice: "Ticket created successfully!"

    else

      render :new,
             status: :unprocessable_entity

    end

  end

  def edit

    if current_user.role == "support"

      @ticket = Ticket.find_by!(
        id: params[:id],
        assigned_to: current_user.id
      )

    else

      @ticket = current_user.tickets.find(
        params[:id]
      )

    end

  end

  def update

    if current_user.role == "support"

      @ticket = Ticket.find_by!(
        id: params[:id],
        assigned_to: current_user.id
      )

    else

      @ticket = current_user.tickets.find(
        params[:id]
      )

    end

    if @ticket.update(ticket_params)

      redirect_to ticket_path(@ticket),
                  notice: "Ticket updated successfully!"

    else

      render :edit,
             status: :unprocessable_entity

    end

  end

  def destroy

    @ticket = current_user.tickets.find(
      params[:id]
    )

    @ticket.destroy

    redirect_to tickets_path,
                notice: "Ticket deleted successfully!"

  end

  private

  def ticket_params

    # SUPPORT STAFF
    if current_user.support?

      params.require(:ticket).permit(
        :title,
        :description,
        :status,
        :priority,
        :assigned_to
      )

    # CUSTOMER
    else

      params.require(:ticket).permit(
        :title,
        :description,
        :priority
      )

    end

  end

end