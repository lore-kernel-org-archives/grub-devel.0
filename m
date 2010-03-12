Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nq3QB-0001o1-6G
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2010 06:52:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nq3Q9-0001nt-Px
	for grub-devel@gnu.org; Fri, 12 Mar 2010 06:52:49 -0500
Received: from [140.186.70.92] (port=35871 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nq3Q9-0001nl-27
	for grub-devel@gnu.org; Fri, 12 Mar 2010 06:52:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Nq3Q8-0002Te-2x
	for grub-devel@gnu.org; Fri, 12 Mar 2010 06:52:48 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:46424)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Nq3Q7-0002Ta-St
	for grub-devel@gnu.org; Fri, 12 Mar 2010 06:52:48 -0500
Received: by bwz19 with SMTP id 19so1000463bwz.26
	for <grub-devel@gnu.org>; Fri, 12 Mar 2010 03:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=1p18v5REphiPe+kMcA8GElIV4HHnLUxKIQWrFbm9KpM=;
	b=t1P6VGHFWfBtzcqZXhRslQJmX3zRXs4eqN66yeh747nBvveImot0SpD2HNrmH5wao9
	oZ32zFd2Qo7OQtTD9cJsvt6ARgMPNBrhn+24/G+Hz0S4uXFmTFWfkT+5g4PC4hpPSGSK
	uU/+xxWb7N9DEP5BW1fT0lz9eJ0PPgZ5Z0cBw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=MsdbfWUZtHMBSwbnoQOM5mHuSwChuYVjUMUzfQ7j91Vm9mAgdm/aeSTTMF2woaTBGq
	BH0Oqlrnb/Cy8ZwzoEskNwkTyYU6cWX0mnprav4M94shxglnx3AyeO2yU3NzZDgGdimY
	GYPWXamQtkSZgYxnpxoSTIpi242Ug/QUqvNW8=
MIME-Version: 1.0
Received: by 10.204.144.156 with SMTP id z28mr870046bku.188.1268394766367; 
	Fri, 12 Mar 2010 03:52:46 -0800 (PST)
Date: Fri, 12 Mar 2010 17:22:46 +0530
Message-ID: <3c6a49541003120352s54150befn209b16817af351a0@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] search for partition using GPT GUID
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Mar 2010 11:52:50 -0000

My mail is actually a reply to the request for a use case from grub2
developers for for the gpt_guid.diff patch ( patch -
http://lists.gnu.org/archive/html/grub-devel/2010-02/msg00094.html and
question - http://lists.gnu.org/archive/html/grub-devel/2010-02/msg00175.html
). This is a very nice feature and should definitely be integrated
into grub2 trunk.

If FS-UUIDs are sufficient then why does Microsoft use the Unique GUID
of a GPT partition in its Boot Configuration Data (equivalent to
grub.cfg, for Windows Boot Manager) instead of the part's NTFS
filesystem UUID for booting Windows (for example)?


