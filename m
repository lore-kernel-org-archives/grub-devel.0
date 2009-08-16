Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mca2b-00058u-HY
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2009 03:20:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mca2Y-00054i-BJ
	for grub-devel@gnu.org; Sun, 16 Aug 2009 03:20:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mca2S-00053s-SI
	for grub-devel@gnu.org; Sun, 16 Aug 2009 03:20:28 -0400
Received: from [199.232.76.173] (port=38406 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mca2S-00053o-KR
	for grub-devel@gnu.org; Sun, 16 Aug 2009 03:20:24 -0400
Received: from mx20.gnu.org ([199.232.41.8]:45146)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1Mca2R-0002TT-Vc
	for grub-devel@gnu.org; Sun, 16 Aug 2009 03:20:24 -0400
Received: from rv-out-0708.google.com ([209.85.198.244])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mca2Q-0006QK-1y
	for grub-devel@gnu.org; Sun, 16 Aug 2009 03:20:22 -0400
Received: by rv-out-0708.google.com with SMTP id c5so322865rvf.2
	for <grub-devel@gnu.org>; Sun, 16 Aug 2009 00:20:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=61PgcG7/UX3PBHexWOvL7jBwi8fhy6V6BEb97AtUvss=;
	b=qOIJk8kboUZ/y3Z9BnaPp2DDpVph1G8kmBNGqCVaVru13nNbDD/SH3UkRccNMTuyJe
	Immi5Ytb+V79yzbX8xw2wCw+rSYovzx/2uV5+fnxeimlRclJIDosIRtTz+5FN6UthupH
	bRscBJQuxdOgSdh1LL4HJ5FzgF0sesi5X1uaY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=MyAdcAPds59ZZ11YqAeiGFEAOa/fTssObaM38E8Lsiy1E8kWmMXLZl9dOKfKev9PUI
	zBI9xcMbDOPV8t9crNlscSQ+hnK+3EqBIJ/Y7U2O8inztfkV0jdho6sKBisjsZDXYH1D
	nTO1ex6cBxAlQSABZjEuWVNWWy+DknNixHvqs=
MIME-Version: 1.0
Received: by 10.141.18.9 with SMTP id v9mr316033rvi.89.1250407219940; Sun, 16 
	Aug 2009 00:20:19 -0700 (PDT)
Date: Sun, 16 Aug 2009 15:20:19 +0800
Message-ID: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: [GITGRUB] FB driver for EFI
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
X-List-Received-Date: Sun, 16 Aug 2009 07:20:30 -0000

Hi,

This patch adds efi fb driver, with it, you can use graphic mode in EFI.

Add the following modules in grub.efi:

video efi_fb gfxterm font png jpeg

And use this in grub.cfg to enable graphics mode: (0x0 means use the
current screen size, you can also specific size like 1280x800)

loadfont /unifont.pf2
set gfxmode="0x0"
terminal_output.gfxterm
background_image /splash.png

The patch can be downloaded at:

http://github.com/bean123/grub/tree/master

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


