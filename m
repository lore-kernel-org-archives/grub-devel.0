Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L9bp7-0000Ah-6z
	for mharc-grub-devel@gnu.org; Mon, 08 Dec 2008 03:50:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L9bp4-0000A9-QI
	for grub-devel@gnu.org; Mon, 08 Dec 2008 03:50:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L9bp3-00009j-QA
	for grub-devel@gnu.org; Mon, 08 Dec 2008 03:50:33 -0500
Received: from [199.232.76.173] (port=48867 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L9bp3-00009g-Jy
	for grub-devel@gnu.org; Mon, 08 Dec 2008 03:50:33 -0500
Received: from fg-out-1718.google.com ([72.14.220.157]:8063)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <machinecat1666@gmail.com>) id 1L9bp3-0004Fv-8c
	for grub-devel@gnu.org; Mon, 08 Dec 2008 03:50:33 -0500
Received: by fg-out-1718.google.com with SMTP id l26so812416fgb.30
	for <grub-devel@gnu.org>; Mon, 08 Dec 2008 00:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=PYZuEQV4XzrJgbPmMQSfaY3ZxuP5awHjh2m9sNX+fMk=;
	b=P0mpxq3DjZjFJ7HZ8ICK5Ud+tBIp//btvfR4YmLrtuT+TJB9AjzGSDRE8zf991qEIe
	Hu00bXeP6/jwJrVm4r9NYwAYg/vS7rdnJA8aMqFbljFdjlaWw1/+C95OCxTPP09Hsa+P
	8aSRfJE0avOLZyja3yyKpYnSzwzIjbsEnj+zE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=JZmx/+VUcWOGBU9in9Cpmv1tuA6wyvKL8B+YQiKr0mZUgozAjqirPP1d0b1loUALsW
	4xuXSY5gXSBKyC/NZqdpbbLjf+YWWA1uTtZIyTzzSuoCb/H6XNBrLXhLI/U4sd05ELtv
	Jmz9n737OyP960iJFpEpKStPlcHY626zJ5XqU=
Received: by 10.86.79.19 with SMTP id c19mr2495388fgb.26.1228726231102;
	Mon, 08 Dec 2008 00:50:31 -0800 (PST)
Received: by 10.86.26.12 with HTTP; Mon, 8 Dec 2008 00:50:31 -0800 (PST)
Message-ID: <28db3f450812080050i4b817d08r72c1405610c8654f@mail.gmail.com>
Date: Mon, 8 Dec 2008 16:50:31 +0800
From: "Alan Zheng" <machinecat1666@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_153990_2413593.1228726231116"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: configure fail for grub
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
X-List-Received-Date: Mon, 08 Dec 2008 08:50:35 -0000

------=_Part_153990_2413593.1228726231116
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello All:

When I configure grub-1.96, I got following error message:

configure: error: neither start nor _start is defined

Could anybody give me some ideas for it?

-- 
Best Regards

Alan Zheng

------=_Part_153990_2413593.1228726231116
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello All:<br><br>When I configure grub-1.96, I got following error message:<br><br><span style="color: rgb(255, 0, 0);">configure: error: neither start nor _start is defined</span><br><br>Could anybody give me some ideas for it?<br clear="all">
<br>-- <br>Best Regards<br><br>Alan Zheng<br>

------=_Part_153990_2413593.1228726231116--


