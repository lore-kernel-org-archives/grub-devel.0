Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHcZ2-00079z-6f
	for mharc-grub-devel@gnu.org; Sat, 12 Jul 2008 06:42:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHcZ0-00079u-HQ
	for grub-devel@gnu.org; Sat, 12 Jul 2008 06:42:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHcYx-00079T-T8
	for grub-devel@gnu.org; Sat, 12 Jul 2008 06:42:49 -0400
Received: from [199.232.76.173] (port=39858 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHcYx-00079Q-OU
	for grub-devel@gnu.org; Sat, 12 Jul 2008 06:42:47 -0400
Received: from venus.a1a-server.de ([80.190.209.162]:50623)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mh166@webdev-solutions.de>) id 1KHcYx-0000rZ-A0
	for grub-devel@gnu.org; Sat, 12 Jul 2008 06:42:47 -0400
Received: from localhost (localhost [127.0.0.1])
	by venus.a1a-server.de (Postfix) with ESMTP id 7A7F83C403
	for <grub-devel@gnu.org>; Sat, 12 Jul 2008 12:42:44 +0200 (CEST)
X-Virus-Scanned: Debian amavisd-new at venus.a1a-server.de
Received: from venus.a1a-server.de ([127.0.0.1])
	by localhost (venus.a1a-server.de [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id 2e1vGBhRO3MP for <grub-devel@gnu.org>;
	Sat, 12 Jul 2008 12:42:39 +0200 (CEST)
Received: from roundcube.web.aditsystems.de (localhost [127.0.0.1])
	by venus.a1a-server.de (Postfix) with ESMTPA id ED3E53C402
	for <grub-devel@gnu.org>; Sat, 12 Jul 2008 12:42:39 +0200 (CEST)
X-DKIM: Sendmail DKIM Filter v2.3.2 venus.a1a-server.de ED3E53C402
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=a1a-server.de;
	s=venus; t=1215859359; bh=yfQqV1y8oWPv8n6WlKVeHqeqDA1Qy6ZBIWutFWRsy
	js=; h=MIME-Version:Date:From:To:Subject:In-Reply-To:References:
	Message-Id; b=XAmEXJvXpEqxbTEN6HxFe5mvfatCgT07jztvny6+CUIpV+GoxqZj
	VlgHQL9PZXPDV32WlfVT7gJpEPU+1SRBNdljjX9zegzqieKP+V3NqP+vSDr9RWpn//H
	2hjZyfMCoMwzd87jI1DLtaE8keElfVyWzQT/DUOXLzgdc0oth2G0=
MIME-Version: 1.0
Date: Sat, 12 Jul 2008 12:42:39 +0200
From: Markus Halm <mh166@webdev-solutions.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <7DA672B175C743B7955AC73903631E2D@fz>
References: <48762C0A.9060201@isaac.cedarswampstudios.org><20080710114900.jom7clri80oswosk-cebfxv@webmail.spamcop.net><4876323D.6020703@isaac.cedarswampstudios.org><ca0f59980807100931k683d60edpccc8ba80d231a7f4@mail.gmail.com><1215710980.5054.14.camel@rd><53927.84.242.81.204.1215814047.squirrel@drak.ucw.cz>
Message-Id: <20080712104239.ED3E53C402@venus.a1a-server.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] GRUB Loading message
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
X-List-Received-Date: Sat, 12 Jul 2008 10:42:50 -0000

<1215815084.2977.15.camel@dv> <7DA672B175C743B7955AC73903631E2D@fz>
X-Priority: 5 (Lowest)
Message-ID: <654e8596f3e819eb069c118dfa310891@ip6-localhost>
X-Sender: mh166@webdev-solutions.de
Received: from p5B0E61F1.dip.t-dialin.net [91.14.97.241] with HTTP/1.1 (POST);
	Sat, 12 Jul 2008 12:42:39 +0200
User-Agent: RoundCube Webmail/0.1b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit



On Sat, 12 Jul 2008 09:59:25 +0200, "Felix Zielcke" <fzielcke@z-51.de>
wrote:
> From: "Pavel Roskin" <proski@gnu.org>
> Sent: Saturday, July 12, 2008 12:24 AM
> To: "The development of GRUB 2" <grub-devel@gnu.org>
> Subject: Re: [PATCH] GRUB Loading message
> 
> 
> The Wiki needs to be updated, too.
> It still points to the CVS Savannah Site
> 

The same applies to the Grub2-site on gnu.org
(http://www.gnu.org/software/grub/grub-2-download.en.html).

What is the URI of the subversion repository, btw? I am new to this mailing
list, so please excuse me if it already has been said.



