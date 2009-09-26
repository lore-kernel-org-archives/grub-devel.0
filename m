Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrfGh-0007Om-GN
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 17:57:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrfGg-0007Nj-9M
	for grub-devel@gnu.org; Sat, 26 Sep 2009 17:57:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrfGf-0007NF-TF
	for grub-devel@gnu.org; Sat, 26 Sep 2009 17:57:26 -0400
Received: from [199.232.76.173] (port=41316 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrfGf-0007N6-M0
	for grub-devel@gnu.org; Sat, 26 Sep 2009 17:57:25 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:31455)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MrfGf-0004uv-7z
	for grub-devel@gnu.org; Sat, 26 Sep 2009 17:57:25 -0400
Received: by fg-out-1718.google.com with SMTP id e21so393775fga.12
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 14:57:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=d+gKlhlyg6OHGDh4sE1r7qz0R+8yLMKvSWTjx+HkG6s=;
	b=ihA7SfU8cbzPtYGALPpiNx37B6dUbZOjoksuKjdD8zUqpWoWCtYyiwboyj+0/2hIO8
	B+7ejvVs5pHjS3v8Bh1J4gge531c+8NhL5B8N8pgeEG7oZMmaKraZm/Rov6GdFNXN4Vn
	ekKEuccV5fZsOk8kembSG/ljWjncyR4DbSveU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=PnWN/aXzRr/TObIRc06eI5+ecj41U9yrhH1BumxvCUviGyavAjqUWxPeH0TV4vJque
	UNRfI5QEEDTP7vxeCwEvNguERCjnGrEOSvNIOZBL85Rwkrfo95HRe1LRD41fC/+Lel+F
	E56LJx1AcG2K+v/GPdCG2n784JUJjYOpkzfi0=
MIME-Version: 1.0
Received: by 10.86.8.36 with SMTP id 36mr2124822fgh.7.1254002243439; Sat, 26 
	Sep 2009 14:57:23 -0700 (PDT)
In-Reply-To: <4ABE2A10.2010302@gmail.com>
References: <ad2655cb0909260128y1fe1902bm11dcdafebbba8906@mail.gmail.com>
	<20090926085720.GV13423@riva.ucam.org>
	<ad2655cb0909260207h8fc6da3tb23695d1ba39cad9@mail.gmail.com>
	<4ABE2A10.2010302@gmail.com>
Date: Sat, 26 Sep 2009 22:57:23 +0100
Message-ID: <ad2655cb0909261457p1830bd0cq45b0ce1a62dd5730@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Sat, 26 Sep 2009 21:57:26 -0000

2009/9/26 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> It's generally a bad idea to chase grub out of MBR+embed area. It often
> results in unreliable configurations. Could you detail your usecase so
> we can seek for a bettere solution?

The other thing sitting in the embedded area is a whole disc encryption product.
It takes up about 60 sectors of the 64 sectors of the embedded area.
I don't think that there is a standard way of managing who has
priority over the embedded area.
I think it would be good if one could put grub into the beginning of a
partition.
The problem with this is that I don't know if there is room to put
grub at the beginning of an ext3
 or lvm partition. If it were possible, it would make grub much more
compatible with Dual boot systems.


