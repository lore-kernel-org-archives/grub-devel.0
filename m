Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K91Wp-0005DY-TY
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 13:33:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K91Wn-0005DC-NL
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:33:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K91Wm-0005Cy-1E
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:33:01 -0400
Received: from [199.232.76.173] (port=52689 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K91Wl-0005Cv-Uk
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:32:59 -0400
Received: from mta11.charter.net ([216.33.127.80]:36208)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K91Wl-0006t8-QQ
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:32:59 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta11.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080618173257.FTAM2622.mta11.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Wed, 18 Jun 2008 13:32:57 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080618173256.SIOD3194.aarprv06.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Wed, 18 Jun 2008 13:32:56 -0400
Message-ID: <485946C9.5070707@isaac.cedarswampstudios.org>
Date: Wed, 18 Jun 2008 13:32:57 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080615174819.GA3506@thorin>
	<1213670869.6330.12.camel@localhost>	<ca0f59980806162006ocace82cw47f264945d56bc22@mail.gmail.com>	<1213713543.6330.24.camel@localhost>	<ca0f59980806170752i1a809977qf0053f112ec4e780@mail.gmail.com>	<1213723385.6330.35.camel@localhost>	<ca0f59980806171035j60abc0cesd5be7f44a765542f@mail.gmail.com>	<1213758847.6330.59.camel@localhost>
	<1213760967.2940.8.camel@rd>	<1213789226.7112.29.camel@localhost>	<ca0f59980806180612j672d2d63oc90fccb84da4b9c1@mail.gmail.com>
	<1213796013.7112.34.camel@localhost>
In-Reply-To: <1213796013.7112.34.camel@localhost>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Wed, 18 Jun 2008 17:33:02 -0000

if it's not too much work to maintain multiple decompression algorithms, 
maybe we can have grub-install pick the weakest compression that still 
shrinks the image enough to fit?  Then only "complicated" setups will 
need LZMA's memory excesses.  (Might not be worth the effort though.)

-Isaac


