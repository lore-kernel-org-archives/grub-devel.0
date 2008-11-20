Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L39Iu-0006Y8-Iz
	for mharc-grub-devel@gnu.org; Thu, 20 Nov 2008 08:10:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L39It-0006Y1-39
	for grub-devel@gnu.org; Thu, 20 Nov 2008 08:10:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L39Ir-0006Xp-Nt
	for grub-devel@gnu.org; Thu, 20 Nov 2008 08:10:38 -0500
Received: from [199.232.76.173] (port=53172 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L39Ir-0006Xm-HA
	for grub-devel@gnu.org; Thu, 20 Nov 2008 08:10:37 -0500
Received: from ug-out-1314.google.com ([66.249.92.171]:22313)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1L39Ir-0006y3-Gy
	for grub-devel@gnu.org; Thu, 20 Nov 2008 08:10:37 -0500
Received: by ug-out-1314.google.com with SMTP id 36so302590uga.17
	for <grub-devel@gnu.org>; Thu, 20 Nov 2008 05:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=cTuNvYfp2xniUxx1AUylBvMvYShlVXWBZMht2GKavSs=;
	b=ZhqPmbnigVAsQUg5ZcW2u4UMIqQDyOkHQvllB/ubqkoVE+slRfM+6yyzW1QsCvytfO
	41ShoSg/OaqiogbsHMZ13+gpM/SgjNLvmT9ds9oB2kVjHdfgZdmL1GBgGQReEJnFOLkg
	ukEg1g/nZySVD5CY7GHIr+kl+I7twW9m+pc0I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Mx5o3QAPsTIA4QmguBcS6awFUHJxZn2Ogdt1fH/nXCQldVYERNoyJx7xIct9Hs9eJC
	BtcQZakFeh06EJHDutK+EDCfZIbWfD7/VkgExlPuWeRd4nq+Gh8794EshKjxbsWQISOB
	pn7RCguTOIL70uhlABq7+Mb15UZvHb/szqOdg=
Received: by 10.86.4.14 with SMTP id 14mr1526428fgd.76.1227186634975;
	Thu, 20 Nov 2008 05:10:34 -0800 (PST)
Received: by 10.86.79.20 with HTTP; Thu, 20 Nov 2008 05:10:34 -0800 (PST)
Message-ID: <511f47f50811200510w3596865ei4188225038f28b8a@mail.gmail.com>
Date: Thu, 20 Nov 2008 18:40:34 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <511f47f50811190124j3b839a3bu9acd011e510bde10@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <511f47f50811190123m70b70b96l7bfb74f0fd20bcd1@mail.gmail.com>
	<511f47f50811190124j3b839a3bu9acd011e510bde10@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [OT] made a blog post about grub 1.96+20080724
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
X-List-Received-Date: Thu, 20 Nov 2008 13:10:39 -0000

Hi all,
 Made it to the level I could understand

http://flossexperiences.wordpress.com/2008/11/19/jaunty-and-grub2/#more-269

There are 2 issues though which I hope came out as well :-

a. There is absolute lack of documentation about how and what a user
is supposed to do.
b. This should not be how an end-user should be doing this. I hope
there is an emergence of a single or multiple GUI tools which lets
end-users touch the /etc/init.d/grub and /etc/default/grub files and
update the boot-loader.

Suggestions, improvements are invited :)
-- 
          Regards,
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/
http://flossexperiences.wordpress.com
065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


