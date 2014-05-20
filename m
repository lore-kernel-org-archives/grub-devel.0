Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WmXWp-0007zv-V5
	for mharc-grub-devel@gnu.org; Mon, 19 May 2014 20:03:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37068)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1WmXWm-0007zX-Vs
	for grub-devel@gnu.org; Mon, 19 May 2014 20:03:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1WmXWm-00031K-9w
	for grub-devel@gnu.org; Mon, 19 May 2014 20:03:32 -0400
Received: from mail-oa0-x236.google.com ([2607:f8b0:4003:c02::236]:54158)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1WmXWm-00031D-4b
	for grub-devel@gnu.org; Mon, 19 May 2014 20:03:32 -0400
Received: by mail-oa0-f54.google.com with SMTP id j17so7102936oag.13
	for <grub-devel@gnu.org>; Mon, 19 May 2014 17:03:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=I51ljXbAJAoOhB9p5t1QZcex8i+auRgWB0kguSB1rWs=;
	b=CTi2nt8K6cjn4uuu4I47N1jeuGWsXb3CVUG8qq49p77lknEz/DnISFzKvdoFrJAK64
	NvrY61TjBZ3anc+cl0vCElCMWL0erDZz4MTKPv/zCFOtwYpxXDdcmlmo/Rmck8dY3Q/G
	ZezHB6us4WJoAm02lBiqDzqjI4wWpRdpPTSVLd7xlRupS+gkihDvAv6iUyNtYzZuUYcy
	R5DiLDLUhJBF/p9zrq591TEwyG19XGkdZHwqTJXy1QAhLwfI7E8ePiW15tcbscarG++s
	Vix9uF8pqCH9FVVs1PNlyU+e3kIehfMXFrvKDRi4/DplOW1yYU4w566DlJeg5rLlyDNW
	CUxQ==
MIME-Version: 1.0
X-Received: by 10.182.213.168 with SMTP id nt8mr38873284obc.7.1400544211105;
	Mon, 19 May 2014 17:03:31 -0700 (PDT)
Received: by 10.60.103.242 with HTTP; Mon, 19 May 2014 17:03:30 -0700 (PDT)
Date: Mon, 19 May 2014 17:03:30 -0700
Message-ID: <CAA0a8nX1N3xymwWAxyBkKVucGg_15a88Y7SR8G98zG95O4ozUA@mail.gmail.com>
Subject: Question: Which module to test if changing code in
	grub-core/script/script.c and grub-core/commands/wildcard.c
From: Mat Troi <mattroisang@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::236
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
X-List-Received-Date: Tue, 20 May 2014 00:03:34 -0000

Hi,

After adding some grub_printf statements for debugging in
grub-core/script/script.c and grub-core/commands/wildcard.c, which
module do I need to load and test to see my printouts?  I tried to
reload normal.mod and run some grub commands but I didn't see my
changes.

Thanks,
Mat

