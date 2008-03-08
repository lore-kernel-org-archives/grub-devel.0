Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JY5TN-0002wY-Pd
	for mharc-grub-devel@gnu.org; Sat, 08 Mar 2008 15:16:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JY5TL-0002sX-R6
	for grub-devel@gnu.org; Sat, 08 Mar 2008 15:16:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JY5TK-0002pp-F9
	for grub-devel@gnu.org; Sat, 08 Mar 2008 15:16:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JY5TK-0002pZ-7P
	for grub-devel@gnu.org; Sat, 08 Mar 2008 15:16:46 -0500
Received: from wx-out-0506.google.com ([66.249.82.230])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JY5TK-0002nX-0L
	for grub-devel@gnu.org; Sat, 08 Mar 2008 15:16:46 -0500
Received: by wx-out-0506.google.com with SMTP id s7so1119566wxc.24
	for <grub-devel@gnu.org>; Sat, 08 Mar 2008 12:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=ZKvIx7MJeNVUJtsUbwe6vp82ISc8Szthxr0kZ9WVnZY=;
	b=bdy6z4+TToIvTuFa2wXSkUpqriEM7VeZzs5ruRFpMlqhyGnjYhkubYLIkr1gKT+71j3t4Ym4P0492MMvBTb+Yi2BXfyXSytQdhIWc030BIYxEuKZi2i9U+vAYfGYPVLrZVhNLHpmAmx2OoSFSCToLsmlPCARpcKEXYJuRrhQBYo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=Vl7HQ4DbNWKhYeN+JWl7ntFUR71BkplzhAIFksF6AcWTx6cUWpau6sKZ0GbH/l3B9GW5PzwA2GRjLopx0sVPaDAr2XaqvK9KXN5/OhfupQ9TBXNXarWzOdK4vDY9NDJh/U7jXC3X/HOJh57KNhpM2NzKOVPpt3MhJPlCPznvAIM=
Received: by 10.70.48.13 with SMTP id v13mr3062895wxv.67.1205007405273;
	Sat, 08 Mar 2008 12:16:45 -0800 (PST)
Received: by 10.70.16.20 with HTTP; Sat, 8 Mar 2008 12:16:45 -0800 (PST)
Message-ID: <5cc84b460803081216j3b95c94ud1345e61cfb0034c@mail.gmail.com>
Date: Sat, 8 Mar 2008 20:16:45 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15725_30735424.1205007405249"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] cdrom access patch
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
X-List-Received-Date: Sat, 08 Mar 2008 20:16:48 -0000

------=_Part_15725_30735424.1205007405249
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Vesa  wrote ..
>I would prefer that CD's would be counted like (cd0) for first CD-ROM
device, (cd1) for >second CD-ROM device, ... and so on. I think it is OK to
first allocate BIOS devices for >CD's and after that use ATA driver for rest
of them. Ata driver can of course be accessed >with ata name too.

Ahh great .. yes I would prefer that also but would it cause confusion with
ls120 etc drivers?

Those funcs do sound the way to go though .. I hope Been can do something
with it =)

------=_Part_15725_30735424.1205007405249
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div><font face="Courier New">Vesa&nbsp; wrote ..</font></div>
<div><font face="Courier New">&gt;I would prefer that CD&#39;s would be counted like (cd0) for first CD-ROM device, (cd1) for &gt;second CD-ROM device, ... and so on. I think it is OK to first allocate BIOS devices for &gt;CD&#39;s and after that use ATA driver for rest of them. Ata driver can of course be accessed &gt;with ata name too.</font><br>
&nbsp;</div>
<div>Ahh great .. yes I would prefer that also but would it cause confusion with ls120 etc drivers?</div>
<div>&nbsp;</div>
<div>Those funcs do sound the way to go though .. I hope Been can do something with it =)</div>

------=_Part_15725_30735424.1205007405249--


