module ApplicationHelper
  def navbar_closed_icon
    inline_svg_tag('<svg class="stroke-primary size-6" data-navbar-target="closed" fill="none" viewBox="0 0 24 24" stroke-width="1.5" aria-hidden="true" data-slot="icon"><path stroke-linecap="round" stroke-linejoin="round" d="M3.75 6.75h16.5M3.75 12h16.5m-16.5 5.25h16.5" /></svg>')
  end

  def navbar_opened_icon
    inline_svg_tag('<svg class="hidden stroke-primary size-6" data-navbar-target="opened" fill="none" viewBox="0 0 24 24" stroke-width="1.5" aria-hidden="true" data-slot="icon"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18 18 6M6 6l12 12" /></svg>')
  end
end
