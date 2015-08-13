Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZPnjX-0000OK-EA
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2015 04:19:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59194)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZPnjV-0000O6-5d
	for grub-devel@gnu.org; Thu, 13 Aug 2015 04:19:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZPnjT-0003cF-W9
	for grub-devel@gnu.org; Thu, 13 Aug 2015 04:19:29 -0400
Received: from mail-oi0-x22e.google.com ([2607:f8b0:4003:c06::22e]:32851)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZPnjT-0003c9-Qu
	for grub-devel@gnu.org; Thu, 13 Aug 2015 04:19:27 -0400
Received: by oio137 with SMTP id 137so22837238oio.0
	for <grub-devel@gnu.org>; Thu, 13 Aug 2015 01:19:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=KelOBAt4x6UpJIi2mrzXz6r4euvSjJ7Bwi0GI1F4M7k=;
	b=hBzApzDtXATYls7tyInrJrijkyshGFaSDeWFG064S++m1EY5N1wlainUEudQr+gojz
	7JSgTOvBHFzuBNbWBa5ks8wsOrZpBbpj97M08igbAmhnlWhdZGEJv+qhK9UiNFJKq0i1
	jawp70ZJASdmSY766ScaFQM6XuGCj/70OKoHaCkzIuyR+RGf4w/U/1pETWCIW0Lguiho
	IocSpc2ujxXD7X5V5McuNu8KGjhTOm2aRsfTqXVAlvYbr5CCnLXhGusO4FlAtl+Q0EuR
	YvN0RxHf53wWEET0QL2Jf3wALQh4lMhQhOXS9UKQbjyy+7Du6v2Sj03zIihpBtlnq0dI
	dVxQ==
MIME-Version: 1.0
X-Received: by 10.202.87.8 with SMTP id l8mr16180870oib.91.1439453967495; Thu,
	13 Aug 2015 01:19:27 -0700 (PDT)
Received: by 10.202.214.12 with HTTP; Thu, 13 Aug 2015 01:19:27 -0700 (PDT)
In-Reply-To: <1439392582-3172342-1-git-send-email-jbacik@fb.com>
References: <1439392582-3172342-1-git-send-email-jbacik@fb.com>
Date: Thu, 13 Aug 2015 11:19:27 +0300
Message-ID: <CAA91j0WtwK6UvWZTTQeEmNz7Y9poA7e65L2Deg3JDikXT3dSxw@mail.gmail.com>
Subject: Re: [PATCH] tcp: ack when we get an OOO/lost packet
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22e
Cc: Josef Bacik <jbacik@fb.com>, kernel-team@fb.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 13 Aug 2015 08:19:30 -0000

On Wed, Aug 12, 2015 at 6:16 PM, Josef Bacik <jbacik@fb.com> wrote:
> While adding tcp window scaling support I was finding that I'd get some packet
> loss or reordering when transferring from large distances and grub would just
> timeout.  This is because we weren't ack'ing when we got our OOO packet, so the
> sender didn't know it needed to retransmit anything, so eventually it would fill
> the window and stop transmitting, and we'd time out.  Fix this by ACK'ing when
> we don't find our next sequence numbered packet.  With this fix I no longer time
> out.  Thanks,

I have a feeling that your description is misleading. Patch simply
sends duplicated ACK, but partner does not know what has been received
and what has not, so it must wait for ACK timeout anyway before
retransmitting. What this patch may fix would be lost ACK packet
*from* GRUB, by increasing rate of ACK packets it sends. Do you have
packet trace for timeout case, ideally from both sides simultaneously?

Did you consider implementing receive side SACK BTW? You have the
right environment to test it :)

>
> Signed-off-by: Josef Bacik <jbacik@fb.com>
> ---
>  grub-core/net/tcp.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/net/tcp.c b/grub-core/net/tcp.c
> index 25720b1..6b411dd 100644
> --- a/grub-core/net/tcp.c
> +++ b/grub-core/net/tcp.c
> @@ -902,7 +902,10 @@ grub_net_recv_tcp_packet (struct grub_net_buff *nb,
>           grub_priority_queue_pop (sock->pq);
>         }
>        if (grub_be_to_cpu32 (tcph->seqnr) != sock->their_cur_seq)
> -       return GRUB_ERR_NONE;
> +       {
> +         ack (sock);
> +         return GRUB_ERR_NONE;
> +       }
>        while (1)
>         {
>           nb_top_p = grub_priority_queue_top (sock->pq);
> --
> 1.8.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

