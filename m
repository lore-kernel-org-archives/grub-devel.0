Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwhVI-00082I-KN
	for mharc-grub-devel@gnu.org; Sat, 10 Oct 2009 15:21:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwhVH-00080y-2g
	for grub-devel@gnu.org; Sat, 10 Oct 2009 15:21:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwhVC-0007um-Js
	for grub-devel@gnu.org; Sat, 10 Oct 2009 15:21:18 -0400
Received: from [199.232.76.173] (port=56309 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwhVC-0007uU-C0
	for grub-devel@gnu.org; Sat, 10 Oct 2009 15:21:14 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:49508)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MwhVB-0005Z5-Dp
	for grub-devel@gnu.org; Sat, 10 Oct 2009 15:21:14 -0400
Received: by pxi40 with SMTP id 40so8290406pxi.24
	for <grub-devel@gnu.org>; Sat, 10 Oct 2009 12:21:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=RZ+2vChh/7bG4TnFFSDe3kd/CBhmninrxP+gxBWtzO0=;
	b=bbzmpfAINMOLOBSK7NkhYTHUjOakFcvifgNeFrMljke+Ks/AqMxC1Z4JSDz6QHhq4z
	Baw9Sq/JfX/5a5qyG3gVhbXPeHmke7hJ0xK8pAHEGQV7Dvz1oWdWPvDca5Dps/HVHPIC
	ee6zIKoo8M8c0Yw1pBAI6y2JJi2FlhmJrjIpk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=v2/6cHicyItttgSrevzUpa7HCTuRCQ2ACY6ZHIBGZFqzR1cScXmda/4hU/ns1MOrGs
	WJMmO2OIaop1SjV616CjFJssyZ+a9K+5VKMuy/KRk2EvkA7pY1pCsomC17fCjECdhYKZ
	DJa4bV1r6izMPFCERYHmDEF2+dlaYzJ7RVWzg=
MIME-Version: 1.0
Received: by 10.140.128.9 with SMTP id a9mr326493rvd.152.1255202472247; Sat, 
	10 Oct 2009 12:21:12 -0700 (PDT)
In-Reply-To: <a5d587fb0910100422p1b6e9d4bh7a8f2de181726b32@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910090857n3c3fe936jb83d2b4549896c3b@mail.gmail.com>
	<ca0f59980910090917l5ad9ddeey23184d4f1f2ecb12@mail.gmail.com>
	<a5d587fb0910090929h31e816fj35766f5b1917b5c6@mail.gmail.com>
	<ca0f59980910090948y7a3a179cjfc165ec49d19b767@mail.gmail.com>
	<a5d587fb0910091027k3744e2e7wd6944b9c10197614@mail.gmail.com>
	<ca0f59980910091132q5df64f9clcbd3f8aa3d709d34@mail.gmail.com>
	<a5d587fb0910091341v1b1f96ddwa4b6262972a16e8e@mail.gmail.com>
	<ca0f59980910092043u6cf7568dl37129a7bd58b0c33@mail.gmail.com>
	<a5d587fb0910100422p1b6e9d4bh7a8f2de181726b32@mail.gmail.com>
Date: Sun, 11 Oct 2009 03:21:12 +0800
Message-ID: <ca0f59980910101221o79b203f8o792c2b4c31e63c5f@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sat, 10 Oct 2009 19:21:19 -0000

Hi,

Update:

Add command menu_start, menu_popup, menu_toggle_mode and menu_refresh.

The new demo shows a menu bar at the left, you can use UP/DOWN key to
navigate, the menu items are:

graphic mode/text mode
This allows you to switch between text mode and graphic mode dynamically.

term
open a popup window that contain a terminal. enter command to execute,
press ESC to close the popup window and return to the main menu

theme
Allow you to change theme, you can select one of three themes in the
popup menu, then press enter to apply, use ESC if you want to skip it.

halt
shutdown the computer

reboot
reboot the computer

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


