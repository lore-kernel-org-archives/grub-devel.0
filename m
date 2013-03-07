Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UDY7v-0003qz-LI
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2013 05:32:43 -0500
Received: from eggs.gnu.org ([208.118.235.92]:51756)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UDY7s-0003oi-2k
	for grub-devel@gnu.org; Thu, 07 Mar 2013 05:32:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UDY7q-00070H-2x
	for grub-devel@gnu.org; Thu, 07 Mar 2013 05:32:40 -0500
Received: from collab.rosalab.ru ([217.199.216.181]:40038)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UDY7p-0006zZ-NS
	for grub-devel@gnu.org; Thu, 07 Mar 2013 05:32:38 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id 886E129C2FA
	for <grub-devel@gnu.org>; Thu,  7 Mar 2013 14:32:35 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id WY1tiGcJfOT6 for <grub-devel@gnu.org>;
	Thu,  7 Mar 2013 14:32:35 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [10.168.1.56])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 05B4529C2EC
	for <grub-devel@gnu.org>; Thu,  7 Mar 2013 14:32:35 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: Re: [PATCH] missed grub_free in icon_manager
Date: Thu, 07 Mar 2013 14:32:34 +0400
Message-ID: <3616787.7In1L3aHOc@icedphoenix>
User-Agent: KMail/4.9.4 (Linux/3.5.0-23-generic; KDE/4.9.4; x86_64; ; )
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="nextPart34068633.zIK6prdpS1"
Content-Transfer-Encoding: 7Bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 217.199.216.181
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
X-List-Received-Date: Thu, 07 Mar 2013 10:32:41 -0000

This is a multi-part message in MIME format.

--nextPart34068633.zIK6prdpS1
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"

>And actually it is. Did you disable warnings and/or -Werror? As this
>shouldn't even compile.
Sorry for wasting your time...
-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru
--nextPart34068633.zIK6prdpS1
Content-Transfer-Encoding: 7Bit
Content-Type: text/html; charset="us-ascii"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html><head><meta name="qrichtext" content="1" /><style type="text/css">
p, li { white-space: pre-wrap; }
</style></head><body style=" font-family:'Ubuntu'; font-size:9pt; font-weight:400; font-style:normal;">
<pre style=" margin-top:12px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px; -qt-user-state:0;"><span style=" font-family:'Courier New,courier';">&gt;And actually it is. Did you disable warnings and/or -Werror? As this</span></pre>
<pre style=" margin-top:0px; margin-bottom:12px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px; -qt-user-state:0;"><span style=" font-family:'Courier New,courier';">&gt;shouldn't even compile.</span></pre>
<pre style=" margin-top:0px; margin-bottom:12px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px; -qt-user-state:0;"><span style=" font-family:'Courier New,courier';">Sorry for wasting your time...</span></pre>
<p style=" margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px; -qt-user-state:0;">-- </p>
<p style=" margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px; -qt-user-state:0;">With best regards,</p>
<p style=" margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px; -qt-user-state:0;">_______________________________</p>
<p style=" margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px; -qt-user-state:0;">Vladimir Testov, ROSA Laboratory.</p>
<p style=" margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px; -qt-user-state:0;">www.rosalab.ru</p></body></html>
--nextPart34068633.zIK6prdpS1--


