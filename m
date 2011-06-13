Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QWqdJ-0003Rv-CF
	for mharc-grub-devel@gnu.org; Wed, 15 Jun 2011 09:59:49 -0400
Received: from eggs.gnu.org ([140.186.70.92]:35044)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yash2learn@gmail.com>) id 1QW49Q-0008Ku-0X
	for grub-devel@gnu.org; Mon, 13 Jun 2011 06:13:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yash2learn@gmail.com>) id 1QW49P-0007ZG-45
	for grub-devel@gnu.org; Mon, 13 Jun 2011 06:13:43 -0400
Received: from mail-yx0-f169.google.com ([209.85.213.169]:53388)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yash2learn@gmail.com>) id 1QW49P-0007Z2-0P
	for grub-devel@gnu.org; Mon, 13 Jun 2011 06:13:43 -0400
Received: by yxp4 with SMTP id 4so205621yxp.0
	for <grub-devel@gnu.org>; Mon, 13 Jun 2011 03:13:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=nYkmYnkrtQX/QJpNxOw6y4h0iAyQxJMm010Xius3dPM=;
	b=YphATaIbT+u9A6K6THhapjpmzVuTQcBIBf+DXN4aRMMGOMzsMpfzWQS8/ZMgSW7Ajh
	RQwPw1Ya2w2E2Qh+oAN52SL/UoMl5IgwbOsowl+KyVnDKmyvkyNFYhtBMXpZ6XEB1ImU
	Gj2jPklXjxmmSUeZYUAIgLI7biLZG3dQlAjLY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=KeqKN6+s5b/llEVR/PrWKLJN/7oUBPCnMve5OvlStIA8ZQ6wJ1NMQf01tdP3skoOnp
	9SNosR1L+vAwxOsX6WAX1LrXX+poKAgVIueDHmckis4eU9euYETIS578xM17FbJQZvcm
	fWtKZN+p2NwQv/HR4IeGXPkWOksPMnW/6K0FY=
MIME-Version: 1.0
Received: by 10.100.50.19 with SMTP id x19mr4918342anx.44.1307960021939; Mon,
	13 Jun 2011 03:13:41 -0700 (PDT)
Received: by 10.100.128.18 with HTTP; Mon, 13 Jun 2011 03:13:41 -0700 (PDT)
Date: Mon, 13 Jun 2011 15:43:41 +0530
Message-ID: <BANLkTinvh=Q5jW2n2TtXHBry_yiXbVOnrA@mail.gmail.com>
Subject: GRUB Source code Info
From: Yash Jain <yash2learn@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.213.169
X-Mailman-Approved-At: Wed, 15 Jun 2011 09:59:44 -0400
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
X-List-Received-Date: Mon, 13 Jun 2011 10:13:48 -0000

Hello all,
I am new to grub bootloaders.
Very first time i am working on a x86 based embedded system.
I want to activate seven segment display during the GRUB to display
some boot info.
Please let me know how can i add and configure a new driver in GRUB.

Also any hints on source code walk through for GRUB will be helpful, i
am interested to learn GRUB in details.

Thanks and Regards,
Yeshpal Jain.

