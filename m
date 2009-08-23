Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfFYK-000215-SY
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 12:04:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfFYI-0001yw-5z
	for grub-devel@gnu.org; Sun, 23 Aug 2009 12:04:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfFYD-0001qt-BH
	for grub-devel@gnu.org; Sun, 23 Aug 2009 12:04:17 -0400
Received: from [199.232.76.173] (port=40928 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfFYD-0001qT-5Z
	for grub-devel@gnu.org; Sun, 23 Aug 2009 12:04:13 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:33060)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <adrian15sgd@gmail.com>) id 1MfFYC-0005YT-Mt
	for grub-devel@gnu.org; Sun, 23 Aug 2009 12:04:12 -0400
Received: by ewy7 with SMTP id 7so1811003ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 09:04:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=+fZAh4+k12OdtG1bN6cETqfDHGPFI0KEJLqYoBCMutY=;
	b=WjoRc/wTL/KtmOYUnavXFS36QsN7j0A/L+T1msRK2DLFsarG9GQVGCdfVCeVm6Xioc
	PVWeDaC0cpfwgQ5N8ky7sT5vhZ35YWb2/cgcsJKN65BLHWVvYhkW1ah1bMFhulCnK/Pv
	i7LG3ulSCGN13ScqGa3ug9vZyQVIFUwAwJXnc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=gNzsrJDAWE2t+w3ZM4TAkSQ8mO1s3kZ8jlipRFZaHpKbd8mM1xBN7TgQHwBVqTFTf+
	fjCX8+CS6CpeKFvzTNgcLMCeqJths7lUJ3Kaf9oAaVydudkPI0NoqSGkjbaeDYmCHPor
	KxH/780Vwpvj7lGTDuEq8Dt8ni7YaXR1Y1x/c=
Received: by 10.210.141.4 with SMTP id o4mr4057970ebd.40.1251043450992;
	Sun, 23 Aug 2009 09:04:10 -0700 (PDT)
Received: from ?213.99.219.2? ([213.99.219.2])
	by mx.google.com with ESMTPS id 7sm2108368eyb.37.2009.08.23.09.04.06
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 23 Aug 2009 09:04:10 -0700 (PDT)
Message-ID: <4A915ED2.1000500@gmail.com>
Date: Sun, 23 Aug 2009 17:22:58 +0200
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.19 (X11/20090103)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980907020148l2028fb3fl706fecc7d8d00f4d@mail.gmail.com>
	<20090823125631.GB22272@thorin>
In-Reply-To: <20090823125631.GB22272@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Some ideas about new features of grub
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
X-List-Received-Date: Sun, 23 Aug 2009 16:04:18 -0000

Robert Millan escribió:
> On Thu, Jul 02, 2009 at 04:48:56PM +0800, Bean wrote:
>> LUA integration.
>> LUA is quite powerful, it's more suitable to do complicated task than
>> sh script. For example, we can use it to detect os at runtime,
>> implement simple commands, or draw the graphic menu.
> 
> I feel similarly about LUA as I do about writable filesystems.  In fact I'm
> considering a configure flag so that it's only enabled only when user
> requests it.
> 
> But I know both Marco and Pavel feel strongly about this.  Please can you
> comment?
> 

I am against a configure flag (if configure is the one from configure, 
make, make install) but a configure flag (as something specified in 
grub.cfg) is ok.

adrian15
-- 
Support free software. Donate to Super Grub Disk. Apoya el software 
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/index.php?pid=10



