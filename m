Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFBDf-0000FL-5x
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 13:06:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFBDd-0000Dc-Lq
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:06:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFBDc-0000BD-2j
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:06:41 -0400
Received: from [199.232.76.173] (port=58844 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFBDb-0000B4-Q4
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:06:39 -0400
Received: from khepri.openbios.org ([80.190.231.112]:38999)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@coresystems.de>) id 1KFBDb-0007bp-F5
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:06:39 -0400
Received: from dslb-088-064-178-084.pools.arcor-ip.net ([88.64.178.84]
	helo=[192.168.0.27])
	by khepri.openbios.org with esmtpsa (TLSv1:AES256-SHA:256)
	(Exim 4.69) (envelope-from <stepan@coresystems.de>)
	id 1KFBDG-0000Pu-I5
	for grub-devel@gnu.org; Sat, 05 Jul 2008 19:06:18 +0200
Message-ID: <486FAA1C.8080006@coresystems.de>
Date: Sat, 05 Jul 2008 19:06:36 +0200
From: Stefan Reinauer <stepan@coresystems.de>
Organization: coresystems GmbH
User-Agent: Thunderbird 2.0.0.14 (Macintosh/20080421)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980807041946u5c7c174eqd1314ae05e475e43@mail.gmail.com>
	<20080705121501.GB1647@thorin>
In-Reply-To: <20080705121501.GB1647@thorin>
X-Enigmail-Version: 0.95.6
OpenPGP: id=3134D111
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Idea: elimination of the normal mode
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
X-List-Received-Date: Sat, 05 Jul 2008 17:06:42 -0000

Robert Millan wrote:
>> About the duplicated commands, we can create a module minicmd to
>> include the most basic command
>>     
>
> Then we can't have a rescue shell before heap is initialised and minicmd
> is loaded.  Should we be concerned about this?
>   
What would one use that rescue shell for?



-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/
Registergericht: Amtsgericht Freiburg • HRB 7656
Geschäftsführer: Stefan Reinauer • Ust-IdNr.: DE245674866



