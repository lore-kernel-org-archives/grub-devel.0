Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NFZlI-0002FB-2i
	for mharc-grub-devel@gnu.org; Tue, 01 Dec 2009 15:55:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NFZlF-0002Co-TF
	for grub-devel@gnu.org; Tue, 01 Dec 2009 15:55:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NFZlB-00028I-2W
	for grub-devel@gnu.org; Tue, 01 Dec 2009 15:55:49 -0500
Received: from [199.232.76.173] (port=37021 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NFZlA-000282-RU
	for grub-devel@gnu.org; Tue, 01 Dec 2009 15:55:44 -0500
Received: from mail-gx0-f224.google.com ([209.85.217.224]:53117)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NFZlA-0007kW-NL
	for grub-devel@gnu.org; Tue, 01 Dec 2009 15:55:44 -0500
Received: by gxk24 with SMTP id 24so2019313gxk.6
	for <grub-devel@gnu.org>; Tue, 01 Dec 2009 12:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=NASy/McX9HS/c12TeNmwH8kFVfLLcuniAoSA7Zlmmbs=;
	b=DKzUUT0q+XvWj3zvaWc/s/64gWnNygdDZreFHI7lkFoC1k4013mcb3H12JyWwPNmtx
	YyUBoi3O0FnxNkwjeIrnkTFCz2ndd7yEzELitqo8si0sNC8ONSdal0VMlbX98ZFyabcu
	8wSyxrQNVmcIi+D0/PGjfl2/62M4FSzgY4+Kk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=ZlqeCLrMEh3b7i+YRLPlIW7yxrP1+4hFymYNzkU6onQCl0ropHaz+npJPyffc6tocG
	cblcRYgGxtVHyzNfy8h4Yxqml44cM2P9v/BT2FdqIcUErLHdd5WXhJmW7SkvfI6/93Qv
	zWy2GTTtmPS0H9NDAg2E5eNNzpe4m6m3HDgxM=
Received: by 10.100.233.40 with SMTP id f40mr2906225anh.112.1259700943750;
	Tue, 01 Dec 2009 12:55:43 -0800 (PST)
Received: from ?192.168.0.75? (cpe-66-69-97-231.satx.res.rr.com [66.69.97.231])
	by mx.google.com with ESMTPS id 15sm218510yxh.22.2009.12.01.12.55.42
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 01 Dec 2009 12:55:42 -0800 (PST)
Message-ID: <4B1582CD.2020906@gmail.com>
Date: Tue, 01 Dec 2009 14:55:41 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B157A71.5060402@gmail.com> <4B157B51.2060402@gmail.com>
In-Reply-To: <4B157B51.2060402@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Customization of GRUB2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 Dec 2009 20:55:50 -0000

Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Bruce Dubbs wrote:
>> I am trying to provide documentation about GRUB2 (1.97.1)
>> customization for the Linux From Scratch book.  I am having quite a
>> bit of trouble finding anything describing how to set up a splash
>> screen directly in grub.cfg.

> Could you help us with documenting grub better? Patches against texinfo
> manual are welcome

I may be able to do that, however, I need to learn it myself.
I don't really mind reading code either, but a general idea about
where the drawing of the menu entries is located would be helpful.

I quick check shows that GRUB2 has 287 .c files, but I suspect that most 
of the menu customization is handled in the term/ directory.

Are there and specifications, design documents, examples, or other 
places that I can look at to better understand GRUB2 menu customization?

>> I've looked in info, faqs, the GRUB2 wiki, and google.  I do find
>> references to /etc/grub.d/05_debian_theme, but that is an indirect way
>> of customizing grub.cfg.  I am trying to show our LFS users how to
>> edit grub.cfg directly.

>> if background_image=/grub/lfs-logo2.png ; then

> There is a space between background_imge and filename, not '='
> if background_image /grub/lfs-logo2.png ; then

This is exactly what I was looking for.  It comes up properly now.
Thanks.

   -- Bruce



