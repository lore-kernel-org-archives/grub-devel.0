Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6dgd-0006me-JV
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2016 08:22:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46461)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6dga-0006mP-M8
	for grub-devel@gnu.org; Tue, 15 Nov 2016 08:22:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6dgX-0003v0-IN
	for grub-devel@gnu.org; Tue, 15 Nov 2016 08:22:04 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:51231)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c6dgX-0003un-7r
	for grub-devel@gnu.org; Tue, 15 Nov 2016 08:22:01 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1666861AbcKONV5 (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 Nov 2016 14:21:57 +0100
Date: Tue, 15 Nov 2016 14:21:57 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: hufman@gmail.com, grub-devel@gnu.org
Subject: Re: Patch: Improve HTTP time by sending Connection:close
Message-ID: <20161115132157.GD16470@router-fw-old.local.net-space.pl>
References: <CAFfisSxz7=6+3_45198omJRRO58Sa2aXX-dwguZToLHfrMyEBQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFfisSxz7=6+3_45198omJRRO58Sa2aXX-dwguZToLHfrMyEBQ@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Nov 2016 13:22:05 -0000

On Sat, Nov 12, 2016 at 09:26:17AM -0800, Walter Huf wrote:
> GRUB's HTTP module declares support for HTTP/1.1, which defaults to
> Connection:keepalive. At the end of the content, the server holds the TCP
> connection open waiting for the next request.
> It seems that grub_net_poll_cards() is watching for the HTTP module to set

Do you have a feeling or are you sure? I think that we have to be sure here.

> net->stall, and otherwise waits the full 400ms GRUB_NET_INTERVAL to return
> to processing. However, HTTP module only sets that flag in specific
> conditions:
>
>    - parse_line detects that we are at the end of downloading a chunked
>    Transfer-Encoding
>    - http_err detects a problem with the underlying TCP connection
>    - http_receive has queued 20 netbuffer packets for processing
>
> If the file is small and takes less than 20 packets, and the server is not
> using chunked encoding, grub_net_poll_cards() will wait the full 400ms
> before continuing to process and finish the file download.
>
> This patch sets Connection:close, which will tell the server to close the
> connection as soon as it has finished sending the file. GRUB closes any
> connections that are left open (in http_seek), so it does not change

Why in http_seek? Is it correct or not?

> performance. When the server disconnects, I think it triggers http_err and

"I think" is too soft. You have to be sure here.

> then quits out of grub_net_poll_cards early.

Lack of SOB.

Have you tested this patch with large/huge number of files to transfer? I have
a feeling that it can slowdown whole transfer in such cases due to number of
connects/disconnects. Maybe this feature should be conditional thing.

Daniel

