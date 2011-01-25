Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhZl9-00081M-9g
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 22:39:59 -0500
Received: from [140.186.70.92] (port=51088 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhZl5-00081H-Gv
	for grub-devel@gnu.org; Mon, 24 Jan 2011 22:39:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1PhZl1-00051R-I4
	for grub-devel@gnu.org; Mon, 24 Jan 2011 22:39:55 -0500
Received: from mail-yi0-f41.google.com ([209.85.218.41]:50427)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1PhZl1-00051F-DD
	for grub-devel@gnu.org; Mon, 24 Jan 2011 22:39:51 -0500
Received: by yia25 with SMTP id 25so1783159yia.0
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 19:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=ae2hPMUr8Iuu0yWaXaoM5hdHiIbkqRjx5JpghvMEyV0=;
	b=Ww5jLg3DGy7J6K8laPn1SW0EdgAOvYSM5Z/5qFymwI6aOk6A61J0n/m9wVv5U6E3/X
	4G0636i1W44I081s1ewag6olfH+BkJp2M1mfghfTnihzef2AR2spXflm6rNXwl2neXCW
	QCnhE6MxSvb1Ecz+Y+xCM7cj7ssYAHW27MgK0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=HZBxRd8QSrjz7XBuezOdAGI87iDcRNzgmatPOVPSkcZUuHMoWNHpp6IUxqMvTDRd9G
	6S+iQFpKX9ETVWtZUJxYJEJflVWQ48XWP+laswhdl6igC5gRDnXVtHud4reJkjoM2mhN
	a8gVdeRbvXakVKZqXKLzMk/vhST0WFO3QRQSM=
Received: by 10.150.211.17 with SMTP id j17mr5529120ybg.225.1295926790747;
	Mon, 24 Jan 2011 19:39:50 -0800 (PST)
Received: from [192.168.0.75] (cpe-72-181-111-242.satx.res.rr.com
	[72.181.111.242])
	by mx.google.com with ESMTPS id 72sm104890yhl.38.2011.01.24.19.39.49
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 24 Jan 2011 19:39:50 -0800 (PST)
Message-ID: <4D3E4604.9050204@gmail.com>
Date: Mon, 24 Jan 2011 21:39:48 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20110125021041.GA4161@pavo.local> <4D3E33EC.5080100@gmail.com>
	<20110125030906.GC4161@pavo.local>
In-Reply-To: <20110125030906.GC4161@pavo.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Documentation bug?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Jan 2011 03:39:58 -0000

Chris Jones wrote:
> On Mon, Jan 24, 2011 at 09:22:36PM EST, Bruce Dubbs wrote:
>> Chris Jones wrote:
> 
>>> I plan to make extensive changes to a multi-boot environment and
>>> I looked in Ã¢â‚¬ËœGNU GRUB Manual 1.99~beta0Ã¢â‚¬â„¢ for a way to create a CD/DVD
>>> that would reflect the state of my grub environment, (including my
>>> /boot/grub/menu.cfg) that would let me boot the system as if I was
>>> booting from the HD. 
>> I don't know where you looked, but the information you refer to is for  
>> GRUB Legacy.  The configuration file for GRUB 2 is /boot/grub/grub.cfg 
> 
> Same place as usual :-)
> 
> http://www.gnu.org/software/grub/manual/grub.html#Making-a-GRUB-bootable-CD_002dROM
> 
> OK wise guy.. I meant â€˜grub.cfgâ€™ ..
> 
> The file referred to in the _grub 1.99_ manual (grub 1.99.. that should
> be grub2 right?) and that is missing from _both_ the ubuntu 10.10 system
> _and_ the tarball, is *stage2_eltorito*. 

You referred to grub.cfg and stage2*.  AFAIK those are GRUB Legacy and 
not GRUB 2.

There does indeed seem to be a problem with the GRUB 2 documentation. 
Most of the files in /usr/lib/grub/i386-pc/ are of type .mod and .img. 
I think the file you want is cdboot.img, but I'm not sure how to use it.

>> Try http://grub.enbug.org/Manual
> 
> Never heard of this site.. 

That's the GRUB Wiki.

   -- Bruce

