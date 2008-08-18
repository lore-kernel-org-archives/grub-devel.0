Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KV7Tq-0004ZR-5C
	for mharc-grub-devel@gnu.org; Mon, 18 Aug 2008 12:21:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KV7To-0004XP-1b
	for grub-devel@gnu.org; Mon, 18 Aug 2008 12:21:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KV7Tm-0004W5-FL
	for grub-devel@gnu.org; Mon, 18 Aug 2008 12:21:15 -0400
Received: from [199.232.76.173] (port=45875 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KV7Tm-0004Vt-3m
	for grub-devel@gnu.org; Mon, 18 Aug 2008 12:21:14 -0400
Received: from khepri.openbios.org ([80.190.231.112]:53131)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <stepan@coresystems.de>) id 1KV7Tl-0006rd-TF
	for grub-devel@gnu.org; Mon, 18 Aug 2008 12:21:14 -0400
Received: from dslb-088-064-187-126.pools.arcor-ip.net ([88.64.187.126]
	helo=[192.168.0.27])
	by khepri.openbios.org with esmtpsa (TLSv1:AES256-SHA:256)
	(Exim 4.69) (envelope-from <stepan@coresystems.de>)
	id 1KV7T7-0001a7-NF
	for grub-devel@gnu.org; Mon, 18 Aug 2008 18:20:34 +0200
Message-ID: <48A9A176.4000400@coresystems.de>
Date: Mon, 18 Aug 2008 18:21:10 +0200
From: Stefan Reinauer <stepan@coresystems.de>
Organization: coresystems GmbH
User-Agent: Thunderbird 2.0.0.16 (Macintosh/20080707)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080817203538.GA27181@thorin> <20080817204201.GA1940@thorin>
In-Reply-To: <20080817204201.GA1940@thorin>
X-Enigmail-Version: 0.95.7
OpenPGP: id=3134D111
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] cleanup in EFI Linux loader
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
X-List-Received-Date: Mon, 18 Aug 2008 16:21:16 -0000

Robert Millan wrote:
> On Sun, Aug 17, 2008 at 10:35:38PM +0200, Robert Millan wrote:
>   
>> -  grub_printf ("   [Linux-EFI, setup=0x%x, size=0x%x]\n",
>> +  grub_printf ("   [Linux, setup=0x%x, size=0x%x]\n",
>>     
>
> I looked at the other Linux loaders, and to be consistent this would have to
> be "Linux-bzImage" instead.  I propose using that then
What about printing the Linux version number there?



-- 
coresystems GmbH • Brahmsstr. 16 • D-79104 Freiburg i. Br.
      Tel.: +49 761 7668825 • Fax: +49 761 7664613
Email: info@coresystems.de  • http://www.coresystems.de/
Registergericht: Amtsgericht Freiburg • HRB 7656
Geschäftsführer: Stefan Reinauer • Ust-IdNr.: DE245674866



