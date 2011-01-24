Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhOa0-0005rD-JY
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 10:43:44 -0500
Received: from [140.186.70.92] (port=47678 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhOZy-0005pk-4u
	for grub-devel@gnu.org; Mon, 24 Jan 2011 10:43:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhOZx-00041v-32
	for grub-devel@gnu.org; Mon, 24 Jan 2011 10:43:41 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:47705)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhOZw-00041i-UV
	for grub-devel@gnu.org; Mon, 24 Jan 2011 10:43:40 -0500
Received: by iyj17 with SMTP id 17so5014577iyj.0
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 07:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=MzlBzMx+/nD3o6Q9ROd+H09dwOTu3qbm27sTbks1qoo=;
	b=krMDWDIXCNvMzftxugPVapXagXLO2TGuiRkf/0QCZuLAi4q+2+JK2UpPVzlaVXSS+k
	j+8gdOIgwrYRCczo92fzbAHJ5uymWZSPJDrBzCNnYep8mrN2NsTxnwLK9rua4M2GCeFq
	48SI2aD/rzQaqN3EodkplIovjaAxLejdUVJp8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=OU35RwwxcgQDA6iiBLS9QfWF/iN0tnJGhq+Xco5ubcE/3Ps5wHY1Sn8R4TUJOVK/oC
	gEXosZBdqdukCOE+BphtUG74cE/61fHfeef96pKLmbJ/ZfRuTKmxd69vgCCK/AvfQZ4M
	6qRIIrwcIO/HkG9EGseLSqFug2WqA9ApdazIQ=
MIME-Version: 1.0
Received: by 10.231.16.132 with SMTP id o4mr4957726iba.154.1295883819205; Mon,
	24 Jan 2011 07:43:39 -0800 (PST)
Received: by 10.231.35.129 with HTTP; Mon, 24 Jan 2011 07:43:39 -0800 (PST)
Date: Mon, 24 Jan 2011 16:43:39 +0100
Message-ID: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>
From: Alberich de megres <alberich2k5@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB_THEME
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Jan 2011 15:43:43 -0000

Hi again!

I'm trying to set up a theme on grub 1.99
But i cannot get nothing more than the usual text baset menu.

I tired setting GRUB_THEME,  set theme="path_to_theme.txt", end some
other but nothing happened.

Can anyone pointme how to load themes on grub?

thanks!

