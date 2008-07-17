Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJSK3-0004EB-Kq
	for mharc-grub-devel@gnu.org; Thu, 17 Jul 2008 08:10:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJSK1-0004D2-UV
	for grub-devel@gnu.org; Thu, 17 Jul 2008 08:10:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJSK0-0004Bo-Mi
	for grub-devel@gnu.org; Thu, 17 Jul 2008 08:10:56 -0400
Received: from [199.232.76.173] (port=38149 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJSK0-0004Bj-Iw
	for grub-devel@gnu.org; Thu, 17 Jul 2008 08:10:56 -0400
Received: from qw-out-1920.google.com ([74.125.92.145]:21196)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <netwhistler@gmail.com>) id 1KJSK0-0000xs-6l
	for grub-devel@gnu.org; Thu, 17 Jul 2008 08:10:56 -0400
Received: by qw-out-1920.google.com with SMTP id 5so446905qwf.24
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 05:10:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=HDGbMyqZwS44lQxySLO0GxCQzV3jAAWsR3z6K4aEWQ0=;
	b=uJwkUqGo8H13257+trajtxxXR0y/OV/7rZqTWHhpnHcsp2tIPSBaTC+QRyQUexN/jS
	ODorJ99Oz6mq+twDZGKOUkWIDz59ykSQFbFcOA5ef0UsjuBn9PupCZDBkX1kM7QRbRra
	ltM2Dn3fFyo7a6+oQmn4Ux6uIaRoxkDJNc3sY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=kv/tDdAhbdx4U+1vdQ0AiDWDg1ryPZwMzrSPY3W0XWs6chV+LDyDg8GX+nsUm0cCBy
	IqsOc7D9MmkTuPPtPPRzHf6Mr2k4F6+8TyXq09rtywhYfn3kny+dWJheMgv3/yiRIFEH
	WUwWfoS6mwoEn3iHvqptJQlLFnDFZWxlBVG04=
Received: by 10.151.108.17 with SMTP id k17mr323406ybm.31.1216296654827;
	Thu, 17 Jul 2008 05:10:54 -0700 (PDT)
Received: by 10.151.13.10 with HTTP; Thu, 17 Jul 2008 05:10:54 -0700 (PDT)
Message-ID: <ce905ae0807170510le6ad14dq19e0617afff6d133@mail.gmail.com>
Date: Thu, 17 Jul 2008 16:10:54 +0400
From: "Alexander Eremin" <netwhistler@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_958_32137221.1216296654811"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Solaris boot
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
X-List-Received-Date: Thu, 17 Jul 2008 12:10:58 -0000

------=_Part_958_32137221.1216296654811
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi all,
Any way to boot Solaris from grub2? I mean: don't use something like
rootnoverify and makeactive
but write at  the end of linux menu.lst something like

root (hd1,1)
kernel /boot/platform/x86/kernel/unix
module /platform/x86/kernel/boot_archive

Can grub2 load solaris 32 kernel?

-- 

Best regards,
Alexander

------=_Part_958_32137221.1216296654811
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">Hi all,<br>Any way to boot Solaris from grub2? I mean: don&#39;t use something like rootnoverify and makeactive<br>but write at&nbsp; the end of linux menu.lst something like <br><br>root (hd1,1)<br>kernel /boot/platform/x86/kernel/unix<br>
module /platform/x86/kernel/boot_archive<br><br>Can grub2 load solaris 32 kernel?<br clear="all"><br>-- <br><br>Best regards,<br>Alexander
</div>

------=_Part_958_32137221.1216296654811--


