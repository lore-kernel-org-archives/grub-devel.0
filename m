Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RxYmE-0003aE-KK
	for mharc-grub-devel@gnu.org; Wed, 15 Feb 2012 01:55:42 -0500
Received: from eggs.gnu.org ([140.186.70.92]:37890)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RxYm9-0003VD-Tf
	for grub-devel@gnu.org; Wed, 15 Feb 2012 01:55:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RxYm5-0001ly-JW
	for grub-devel@gnu.org; Wed, 15 Feb 2012 01:55:37 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:47097)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RxYm5-0001lr-GN
	for grub-devel@gnu.org; Wed, 15 Feb 2012 01:55:33 -0500
Received: by obbta7 with SMTP id ta7so1265959obb.0
	for <grub-devel@gnu.org>; Tue, 14 Feb 2012 22:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=84SZuOYDyiSgU71uId0Vhs60tr71gsTCRSSefYc9eQ0=;
	b=FUQfNAgIRobTXr/0r++SpwfBJLaUQlHuwdUbevRLLaCXSny5FC0HoMjXQ61X/mICNw
	5bWcyI5TB+Hh6UCIL3UbA2kcRXYOwXJd+N7yAbasEXy3jGBUseFJacj8rIIwh2fZGomE
	+EQCUeujU8G2QyA1U19OmkH7t2Qe4RDWCKLX0=
Received: by 10.60.21.8 with SMTP id r8mr2041328oee.64.1329288932295; Tue, 14
	Feb 2012 22:55:32 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.50.234 with HTTP; Tue, 14 Feb 2012 22:55:11 -0800 (PST)
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Wed, 15 Feb 2012 12:25:11 +0530
Message-ID: <CAMPnHXwer6kYarnv_nXzcmuR0DLAvc0VS54Hjajxk=4rdq2-ew@mail.gmail.com>
Subject: Request: FS support in search hints
To: grub-devel <grub-devel@gnu.org>, 
	=?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Wed, 15 Feb 2012 06:55:38 -0000

Hi,
    Is it possible to add support for --hints-fs=ext4 (for example) in
grub-probe hints_string and to the search command in grub2 env. Whi;e
hints speeds up the search for the partition, it does not speed up the
fs related tasks due to some time taken for detecing the filesystem of
the partition. This might speed up the search using FS LABEL and FS
UUID for which grub2 first tries each FS one by one before checking
the UUID/LABEL.

Also in grub-install (and other scripts), for example

"${pkgdatadir}/grub-mkconfig_lib" =>
"/usr/share/grub-efi/grub-mkconfig_lib" , while the file is at
"/usr/share/grub/grub-mkconfig_lib" . grub-mkconfig_lib should honour
the program-transform-name option passed to configure. Please fix
this. Thanks in advance.

Regards.

Keshav

