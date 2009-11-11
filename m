Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8IEn-00040N-7n
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 13:48:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8IEl-0003yM-Jf
	for grub-devel@gnu.org; Wed, 11 Nov 2009 13:48:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8IEg-0003rt-Kb
	for grub-devel@gnu.org; Wed, 11 Nov 2009 13:48:10 -0500
Received: from [199.232.76.173] (port=45303 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8IEg-0003rY-AG
	for grub-devel@gnu.org; Wed, 11 Nov 2009 13:48:06 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:47419)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N8IEf-0006Ep-UH
	for grub-devel@gnu.org; Wed, 11 Nov 2009 13:48:06 -0500
Received: by pwi9 with SMTP id 9so908466pwi.26
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 10:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=49l3aZmoq+oW4WCkeMVj8WojRZfa888qAgVCI+tN9R0=;
	b=nQM6T0K6L008ja9W11lZOYQTGLVjmQzksLaXDG8VTsAxb8H4ag8VNdEzkiZdANiYal
	U9ZcOrQVfJGfmMuwiGdDhy5dt+9/+4koaQw3zbgdVJuybMLkHj9a5zm8kbicnH2egre2
	tajrD48Ee/ymuXBbIpixzQeukvO8Mqvxv2pvE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=eRhE/71L7ZPRiZ+Og6PDgm7tIncxgYJlssPmS17l4sErVDQUjmTlmGUB/3GBd2pUp9
	kCu+bkODDb5hpQFIiu4yA1A+51BWQSsVURnNvpV+Lnokp346t5982t0uR6tCE6QFDrDW
	BmndBwxpJlubsquEHFuWC6PgGZgsPofYiICjk=
MIME-Version: 1.0
Received: by 10.140.208.20 with SMTP id f20mr110427rvg.126.1257965284571; Wed, 
	11 Nov 2009 10:48:04 -0800 (PST)
Date: Thu, 12 Nov 2009 02:48:04 +0800
Message-ID: <ca0f59980911111048k4915e817ub32fcc74933d624e@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [BURG] PPA binary package available for ubuntu karmic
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
X-List-Received-Date: Wed, 11 Nov 2009 18:48:11 -0000

Hi,

I just upload a ppa package for my experimental branch. The address is
as follows:

deb http://ppa.launchpad.net/bean123ch/burg/ubuntu karmic main
deb-src http://ppa.launchpad.net/bean123ch/burg/ubuntu karmic main

BTW, I also create a theme package contain three themes, proto, ubuntu
and winter. The resource file are based on Colin's menu demo:

http://grub4dos.sourceforge.net/themes.tar.bz2

Detail information can be found at the documentation page:

https://help.ubuntu.com/community/Burg

-- 
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


