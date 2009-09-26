Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrUoC-000344-Gi
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 06:47:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrUo9-00033V-R7
	for grub-devel@gnu.org; Sat, 26 Sep 2009 06:47:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrUo4-00031u-7U
	for grub-devel@gnu.org; Sat, 26 Sep 2009 06:47:16 -0400
Received: from [199.232.76.173] (port=35124 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrUo3-00031Y-L7
	for grub-devel@gnu.org; Sat, 26 Sep 2009 06:47:11 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:60772)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MrUo2-0004MK-Nj
	for grub-devel@gnu.org; Sat, 26 Sep 2009 06:47:11 -0400
Received: from [85.180.53.161] (e180053161.adsl.alicedsl.de [85.180.53.161])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0Lio4j-1MEb9E2OoX-00cZqY; Sat, 26 Sep 2009 12:47:09 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ad2655cb0909260340l1e209f91se19fc3d6ac202b9@mail.gmail.com>
References: <ad2655cb0909260128y1fe1902bm11dcdafebbba8906@mail.gmail.com>
	<20090926085720.GV13423@riva.ucam.org>
	<ad2655cb0909260207h8fc6da3tb23695d1ba39cad9@mail.gmail.com>
	<20090926091338.GW13423@riva.ucam.org>
	<ad2655cb0909260340l1e209f91se19fc3d6ac202b9@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 26 Sep 2009 12:47:08 +0200
Message-Id: <1253962028.2804.15.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/t/yqmxlDaI8DY9OFg0lFlet2UE4JlNP+LhQ8
	LL5Gk1PYOu3yODk1KG+T3mbnqx4XGOZmFtjWS3OZV+WEQyJSvJ
	OxfqQlbMGzsIBHH/5t1OQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Protection of boot sector and embedded area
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
X-List-Received-Date: Sat, 26 Sep 2009 10:47:18 -0000

Am Samstag, den 26.09.2009, 11:40 +0100 schrieb James Courtier-Dutton:
> 2009/9/26 Colin Watson <cjwatson@ubuntu.com>:
> >
> > In any case, run 'sudo dpkg-reconfigure grub-pc' and make sure no
> > devices are selected for the "GRUB install devices:" question.
> >
> Thank you. Just out of interest, where is the answer to that question stored?

Inside the debconf database.
/var/cache/debconf/

> Just to clarify, by selecting "no devices", grub boot sector will
> never be installed/upgraded automatically?

Yes

-- 
Felix Zielcke
Proud Debian Maintainer



