Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Eg683-0000yw-9r
	for mharc-grub-devel@gnu.org; Sat, 26 Nov 2005 14:54:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Eg681-0000yS-Cr
	for grub-devel@gnu.org; Sat, 26 Nov 2005 14:54:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Eg67j-0000vL-BJ
	for grub-devel@gnu.org; Sat, 26 Nov 2005 14:54:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Eg67j-0000vI-8c
	for grub-devel@gnu.org; Sat, 26 Nov 2005 14:54:15 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Eg67i-0005sX-DC
	for grub-devel@gnu.org; Sat, 26 Nov 2005 14:54:14 -0500
Received: from kotoba.storever.com (kotoba.oasis.nexedi.com [212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id DD40C3C000E77
	for <grub-devel@gnu.org>; Sat, 26 Nov 2005 21:08:00 +0100 (CET)
Received: from ip6-localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id C35D93C000E6D
	for <grub-devel@gnu.org>; Sat, 26 Nov 2005 21:08:00 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 26 Nov 2005 20:54:08 +0100
User-Agent: KMail/1.7.2
References: <435B72E9.6070603@nic.fi> <4387AC45.20208@nic.fi>
	<20051126153624.3b4f486f@synapse>
In-Reply-To: <20051126153624.3b4f486f@synapse>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200511262054.09053.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.500001, version=0.17.2
Subject: Re: Video subsystem draft
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 26 Nov 2005 19:54:33 -0000

On Saturday 26 November 2005 03:36 pm, Vincent Pelletier wrote:
> By the way, there is already a font format handled by IEEE1275
> frame buffercards.
> From the standard :
>
> set-font ( addr width height advance min-char #glyphs -- )
> Set the current font as specified.

If my understanding is correct, the firmware does not handle multiple widths 
of fonts. If I'm wrong, correct me.

> By the way, I think we should start a discussion on the API common to
> all architectures for framebuffer handling.

Vesa is doing this, IIRC.

Okuji



