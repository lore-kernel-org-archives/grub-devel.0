Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlnD7-0004HL-Cm
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 13:13:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlnD5-0004Gz-A9
	for grub-devel@gnu.org; Thu, 10 Sep 2009 13:13:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlnD1-0004Fb-0z
	for grub-devel@gnu.org; Thu, 10 Sep 2009 13:13:26 -0400
Received: from [199.232.76.173] (port=42003 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlnD0-0004FY-Lg
	for grub-devel@gnu.org; Thu, 10 Sep 2009 13:13:22 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:60574)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MlmyM-00023b-Ot
	for grub-devel@gnu.org; Thu, 10 Sep 2009 12:58:15 -0400
Received: from [85.180.61.118] (e180061118.adsl.alicedsl.de [85.180.61.118])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MKt2u-1MlmyJ3Et5-000Rte; Thu, 10 Sep 2009 18:58:11 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090910153729.GA13423@riva.ucam.org>
References: <20090910153729.GA13423@riva.ucam.org>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Sep 2009 18:58:10 +0200
Message-Id: <1252601890.2908.39.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.92 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19gG3ylPJBxYzXqhgqR1bs3WhS6bHkqwPpUk1U
	r8o+Pld43VubMIz0wvDsi8PidOilyUh7/tCbf9SG5cKjUv1iwR
	04OBkPTaA5O9H0vpAyD8LsN13OujrGu
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Don't try to use help2man when cross-compiling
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
X-List-Received-Date: Thu, 10 Sep 2009 17:13:27 -0000

Am Donnerstag, den 10.09.2009, 16:37 +0100 schrieb Colin Watson:
> John Taylor reported that this patch fixes one of his problems in
> http://savannah.gnu.org/bugs/?27349. It's been a while since I had
> anything to do with Autoconf's cross-compiling support, so does this
> look reasonable? The "cross_compiling" variable was added in a
> considerably older version of Autoconf than we already require.
> 
> 2009-09-10  Colin Watson  <cjwatson@ubuntu.com>
> 
> 	* configure.ac: Don't look for help2man when cross-compiling.  Fixes
> 	part of bug #27349.
> 

Hm maybe there should be a warning, that there won't be any man pages
(even though they would be anyway only the --help output)


-- 
Felix Zielcke
Proud Debian Maintainer



