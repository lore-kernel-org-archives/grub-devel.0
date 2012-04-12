Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SIJW0-0001xV-2k
	for mharc-grub-devel@gnu.org; Thu, 12 Apr 2012 08:52:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34238)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tripun@gmail.com>) id 1SIJVs-0001wK-Va
	for grub-devel@gnu.org; Thu, 12 Apr 2012 08:52:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tripun@gmail.com>) id 1SIJVm-0003uH-H1
	for grub-devel@gnu.org; Thu, 12 Apr 2012 08:52:36 -0400
Received: from mail-vx0-f169.google.com ([209.85.220.169]:64606)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tripun@gmail.com>) id 1SIJVm-0003uB-Ac
	for grub-devel@gnu.org; Thu, 12 Apr 2012 08:52:30 -0400
Received: by vcbfk14 with SMTP id fk14so1653776vcb.0
	for <grub-devel@gnu.org>; Thu, 12 Apr 2012 05:52:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=L3TleH1TTNniqgXCW5iWLo7TEekL38ukVVoO5jcaxoA=;
	b=lAm7Ath4BFmZsMLpEXvBzKW5vk29cw1jz+BNn0jYTsPgSt3gGY6AD/UGAp//tlcqjm
	RPu+hXjlq7twJAuzBZCqxgbqYGeNUsHfVl4wPLp7W1eY2MPFgnfS1Yx1pZ8liO1KQ3Ee
	JoVHduIdiESFv2xpERAcAdR5xJrzOHo6O+kqQQqqJ5iywAAf4iTHsZXMNPGjtyQczeiQ
	HCCI6dSxaXmdvRdVx23pHe+GMJ8TsVGVSPgaGxENidXlv/VdxIxRZ7Y/I4El+00Jv1UE
	WNIsmz6TkvQT0l7TCtGyogy2TEZocrVQj1mCMzSGI1t6PB/CjWvxat2q5O+E6ywiY/M5
	FOLA==
Received: by 10.52.26.48 with SMTP id i16mr979445vdg.32.1334235147872; Thu, 12
	Apr 2012 05:52:27 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.176.137 with HTTP; Thu, 12 Apr 2012 05:52:12 -0700 (PDT)
From: tripun goel <tripun@gmail.com>
Date: Thu, 12 Apr 2012 18:22:12 +0530
Message-ID: <CAF49s6Ge9LZ50rVxeoSDssXAPAS3SoekUkgLuKU30sL2LyCPsQ@mail.gmail.com>
Subject: disklabel support
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Thu, 12 Apr 2012 12:52:42 -0000

Hi all ,
Well I  wonder whether there is a way for  grub2 to support 64 bit
disklabels (for eg  DragonflyBSD disklabel) or not ? I could not find
it  on any help manual

If not , then can somebody suggest how should i go about editing the
source code to add support for such a disklabel .
Please help
Thank you
Tripun

