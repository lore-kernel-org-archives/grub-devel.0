Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3qGA-0008D6-9x
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2009 08:07:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3qG7-0008CN-Cd
	for grub-devel@gnu.org; Fri, 30 Oct 2009 08:07:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3qG1-0008Ac-Fq
	for grub-devel@gnu.org; Fri, 30 Oct 2009 08:07:09 -0400
Received: from [199.232.76.173] (port=58849 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3qG1-0008AW-CZ
	for grub-devel@gnu.org; Fri, 30 Oct 2009 08:07:05 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:40864)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N3qG0-0000Yi-V3
	for grub-devel@gnu.org; Fri, 30 Oct 2009 08:07:05 -0400
Received: by pwj10 with SMTP id 10so642803pwj.26
	for <grub-devel@gnu.org>; Fri, 30 Oct 2009 05:07:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=eLb2x7UIHGuAW5k0Xw0pNkcNsxQetPsr32W+iGfrsrE=;
	b=SXFq+79XMaQ+OLOOKR9YnXV1osvp+/GBBYGeCLSSG3ORcX6syn1Gjmml9imIkIfIK6
	LxFGBJRMsnUjlEid6zhGccufgucXcGRnVPKdm+xClTgJrqxgaFNXEFn9onq5ylMw7REj
	T5pUp5RU5dWVsEw3OSnItUf/SoqustXSPwnzo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=YkbN6qBuSCycSu7L+XKBA6yfNm4ZUmOpyEceSgpN0Sc4tmR167BGrValI7wSy1CW80
	rNB1SlZM+T3TSgdk1smqUUwLOGwTMvIioSiGgluIpwk02LqgVc5ckA/oWhKGHtGH32Ma
	geOVSOugVe6ibsUB5oU8Is7K46OQ+YT1NY0TU=
MIME-Version: 1.0
Received: by 10.141.12.11 with SMTP id p11mr81462rvi.231.1256904424025; Fri, 
	30 Oct 2009 05:07:04 -0700 (PDT)
In-Reply-To: <ca0f59980910290252w3767e00bm96f50cb1766038c4@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910261124k7c9fb2ej2247174fb34995f@mail.gmail.com>
	<ca0f59980910271034t62c069efo3dec7ec986c24aa5@mail.gmail.com>
	<ca0f59980910281329v336841e4oe96954b7368737d7@mail.gmail.com>
	<4AE8B3B3.7090103@gmail.com>
	<ca0f59980910282024m63c4fc14na8c2e6f19d7b1aa6@mail.gmail.com>
	<4AE95BEC.4040102@gmail.com>
	<ca0f59980910290225g7dbbdea6id71b458db4b61bc2@mail.gmail.com>
	<4AE96168.8070605@gmail.com>
	<ca0f59980910290252w3767e00bm96f50cb1766038c4@mail.gmail.com>
Date: Fri, 30 Oct 2009 20:07:03 +0800
Message-ID: <ca0f59980910300507w8f92b21r5f462099c85f936@mail.gmail.com>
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
X-List-Received-Date: Fri, 30 Oct 2009 12:07:11 -0000

Hi,

Update:

Support enter key in edit. You can use enter key to break a line into
two. Use backspace at the beginning of a line to join two lines into
one.

Support md5 password. Use utility grub-mkpasswd to generate md5
password, for example:

grub-mkpasswd 123456

Output:
$1$qn6KtRs$nO9.aB.p85BBI2w.KYko6.

The use this in grub.cfg:

password --md5 admin '$1$qn6KtRs$nO9.aB.p85BBI2w.KYko6.'

Don't forget the '' otherwise $ would be used to expand variable.

-- 
Bean

My repository: https://launchpad.net/burg


