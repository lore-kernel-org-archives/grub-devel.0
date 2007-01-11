Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H4xs8-0003jt-RU
	for mharc-grub-devel@gnu.org; Thu, 11 Jan 2007 06:13:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H4xs7-0003jg-Vr
	for grub-devel@gnu.org; Thu, 11 Jan 2007 06:13:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H4xs4-0003jA-T8
	for grub-devel@gnu.org; Thu, 11 Jan 2007 06:13:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H4xs4-0003j7-Pe
	for grub-devel@gnu.org; Thu, 11 Jan 2007 06:13:24 -0500
Received: from [199.203.54.245] (helo=vl654.host245.netvision.net.il)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1H4xs4-0003lW-8A
	for grub-devel@gnu.org; Thu, 11 Jan 2007 06:13:24 -0500
Received: from [192.168.210.243] (89-138-55-219.bb.netvision.net.il
	[89.138.55.219]) (authenticated bits=0)
	by mail1.mirimar.net (8.13.4/8.13.4/Debian-3sarge3) with ESMTP id
	l0BBDAOr031514
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 11 Jan 2007 13:13:12 +0200
Message-ID: <45A61BC8.5080000@beamartyr.net>
Date: Thu, 11 Jan 2007 13:13:12 +0200
From: Issac Goldstand <margol@beamartyr.net>
Organization: Mirimar Networks
User-Agent: Thunderbird 1.5.0.9 (Windows/20061207)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.64.0701110906310.16668@boston.corp.fedex.com>
	<Pine.LNX.4.64.0701110924251.16668@boston.corp.fedex.com>
In-Reply-To: <Pine.LNX.4.64.0701110924251.16668@boston.corp.fedex.com>
X-Enigmail-Version: 0.93.0.0
OpenPGP: url=http://www.beamartyr.net/pubkey.asc
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: grub.cfg sytax ... need help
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
X-List-Received-Date: Thu, 11 Jan 2007 11:13:28 -0000

I couldn't get @  "Name" {} working either, but menuentry "Name" {}
seems to work.

  Issac

Jeff Chua wrote:
> 
> I should add that upon power up, grub2 doesn't read the grub.cfg, but
> from commandline, specifying "configfile (hd0,14)/grub/grub.cfg"
> successfully loaded the mneu entry, and $prefix=(hd0,14)/grub.
> 
> Previous cvs downloaded prior to Dec 19 2006 works fine.
> 
> Is there a syntax change? I've traced down to this ...
> 
> Right after it read '@ "Linux Init" {', it jumps to
> grub_normal_init_page().
> 
> 
> Thanks,
> Jeff
> 
> On Thu, 11 Jan 2007, Jeff Chua wrote:
> 
>>
>> The recent grub2 cvs doesn't seem to recognize this anymore ...
>>
>>     @ "Linux Init" {
>>         linux (hd0,14)/linux/bzc1 root=/dev/sda2 resume=/dev/sda3
>>     }
>>
>> What's the new syntax?
>>
>> Thanks,
>> Jeff
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


