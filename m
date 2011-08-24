Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qw9a5-0000HG-Ow
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2011 05:17:05 -0400
Received: from eggs.gnu.org ([140.186.70.92]:35730)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1Qw9a3-0000H4-8E
	for grub-devel@gnu.org; Wed, 24 Aug 2011 05:17:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1Qw9a0-0000mc-N2
	for grub-devel@gnu.org; Wed, 24 Aug 2011 05:17:03 -0400
Received: from mail-pz0-f44.google.com ([209.85.210.44]:58083)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1Qw9a0-0000mD-IT
	for grub-devel@gnu.org; Wed, 24 Aug 2011 05:17:00 -0400
Received: by pzk36 with SMTP id 36so630735pzk.17
	for <grub-devel@gnu.org>; Wed, 24 Aug 2011 02:16:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:sender:from:date:x-google-sender-auth:message-id
	:subject:to:content-type;
	bh=UYPPfM6SXaxYdtZOIRimw4BsgQUdx/M1WfIeeLsPVd4=;
	b=cHAg1wMbwX2xIWswpau24pFCJZRR30ZYRlSuASRbSZp+Md3UW1sfO5LgetNzGV1Od/
	MSOJuW9FBcSA7MR7AExzg1IJc2rmFqx8r0xLic/IIbZ/WUQAesrrWF+P42qpDiEsv/Xz
	0cLR4xBwI9LIvw6vp27Nc17PNI26ax6aVcfRM=
Received: by 10.142.174.3 with SMTP id w3mr2796349wfe.244.1314177418053; Wed,
	24 Aug 2011 02:16:58 -0700 (PDT)
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.142.226.16 with HTTP; Wed, 24 Aug 2011 02:16:38 -0700 (PDT)
From: Michal Suchanek <hramrach@centrum.cz>
Date: Wed, 24 Aug 2011 11:16:38 +0200
X-Google-Sender-Auth: _cb8rDi6ULrbJFJi9-Fp9eHB7ew
Message-ID: <CAOMqctR7bkfgax6nz+K9RLT5pahOUg-ZpWwtFVOQgwZ=uZzWcA@mail.gmail.com>
Subject: Timeout broken with serial port
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.44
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
X-List-Received-Date: Wed, 24 Aug 2011 09:17:04 -0000

Hello,

I was experiencing a mysterious error with grub. It would not boot
with timeout set.

It turns out that setting serial IO disables timeout.

grub-pc        1.99-11ubuntu1

I think it used to work with earlier grub, I have this file for ages:

# cat /etc/grub.d/03_serial
#!/bin/sh

echo serial --unit=0 --speed=115200
echo terminal_input --append serial\; terminal_output --append serial

