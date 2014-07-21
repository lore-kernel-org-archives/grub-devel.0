Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X9LHB-0007As-0O
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2014 17:37:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59799)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1X9LH8-0007Aj-CV
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:37:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1X9LH7-0003gG-IA
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:37:38 -0400
Received: from mail-vc0-x235.google.com ([2607:f8b0:400c:c03::235]:37031)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1X9LH7-0003gA-Dp
	for grub-devel@gnu.org; Mon, 21 Jul 2014 17:37:37 -0400
Received: by mail-vc0-f181.google.com with SMTP id lf12so13278645vcb.40
	for <grub-devel@gnu.org>; Mon, 21 Jul 2014 14:37:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Mcr/MqEjIuxk8khYWiyqSqlMUL6h8Uov4zF1XkX3xHM=;
	b=B+siGQVOXD4zujDBUOEFrWqQGFWGRsLxSPG93ran7FqZKvdRI/g5PNAUFE0iDnL/IW
	Y+3dghVLS1ltPA89PVjPIsK1N0F5r5pgKDv9wMe/G1u33qWqnyWpYl4e2Ym6gZ2CzoJ1
	7nk7V32CvPQKMd1tgAkBw2CdwPxyp4QIlG678qfX8Gc2ZNxF5e5tKgyoFp+in+wFfx71
	7fqvCGI5+J4QdabUPcR3sxtt7Wlkq9qUSLLt5kGibX4/TgkwB4jtLkkST16tFceR4TKw
	geX6r0wLhMAeSOxRH8aqZQE9cWWoYE3fxkJ4mE87CQAaA4+DBpCxzkLH5lmUT6ATSElw
	GLUg==
MIME-Version: 1.0
X-Received: by 10.220.250.203 with SMTP id mp11mr33754104vcb.2.1405978656697; 
	Mon, 21 Jul 2014 14:37:36 -0700 (PDT)
Received: by 10.220.155.72 with HTTP; Mon, 21 Jul 2014 14:37:36 -0700 (PDT)
In-Reply-To: <53CD678D.6090704@gmail.com>
References: <20140702124650.683dd1a1@rsbsd.rsb>
	<20140702163755.50be186b@rsbsd.rsb>
	<20140702175254.5bc1b2ab@rsbsd.rsb> <53CD678D.6090704@gmail.com>
Date: Mon, 21 Jul 2014 15:37:36 -0600
Message-ID: <CAKcyEGq9fJDEU5B=JBRJghQ5yF_YH-j9GPdhjLyjT0DETi9L5w@mail.gmail.com>
Subject: Re: Chainloadig from grub2 to isolinux
From: Ben Hildred <42656e@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, phcoder@gmail.com,
	rsb@berentweb.com
Content-Type: multipart/alternative; boundary=089e013d050264f05504febaeac0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::235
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
X-List-Received-Date: Mon, 21 Jul 2014 21:37:40 -0000

--089e013d050264f05504febaeac0
Content-Type: text/plain; charset=UTF-8

>
> Debian has no support of booting over image on a network server. It's a
> problem with initrd scripts, not GRUB
>
This is not entirely true (actually almost entirely wrong). Debain has no
provisions for booting iso images from a server. The netboot images work
just fine. (including live images)


-- 
--
Ben Hildred
Automation Support Services
303 815 6721

--089e013d050264f05504febaeac0
Content-Type: text/html; charset=UTF-8

<div dir="ltr"><div class="gmail_extra"><div class="gmail_quote"><blockquote class="gmail_quote" style="margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex">
<div class="">Debian has no support of booting over image on a network server. It&#39;s a<br></div>
problem with initrd scripts, not GRUB<br></blockquote>This is not entirely true (actually almost entirely wrong). Debain has no provisions for booting iso images from a server. The netboot images work just fine. (including live images)<div>
<br></div></div><div><br></div>-- <br><div>--</div><div><div>Ben Hildred</div><div>Automation Support Services</div></div><div>303 815 6721</div>
</div></div>

--089e013d050264f05504febaeac0--

