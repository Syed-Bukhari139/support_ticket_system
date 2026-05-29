class DashboardController < ApplicationController

  before_action :authenticate_user!

  def index

    # SUPPORT STAFF
    if current_user.support?

      @tickets = Ticket.where(
        assigned_to: current_user.id
      )

    # CUSTOMER
    else

      @tickets = current_user.tickets

    end

    # STATS
    @total_tickets = @tickets.count

    @open_tickets = @tickets.where(
      status: "Open"
    ).count

    @in_progress_tickets = @tickets.where(
      status: "In Progress"
    ).count

    @closed_tickets = @tickets.where(
      status: "Closed"
    ).count

    # RECENT TICKETS
    @recent_tickets = @tickets
                        .order(created_at: :desc)
                        .limit(5)

  end

end