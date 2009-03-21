Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LkvwW-00031j-6B
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 03:48:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LkvwU-00031S-9D
	for grub-devel@gnu.org; Sat, 21 Mar 2009 03:48:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LkvwP-0002xo-J0
	for grub-devel@gnu.org; Sat, 21 Mar 2009 03:48:29 -0400
Received: from [199.232.76.173] (port=49511 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LkvwP-0002xZ-D7
	for grub-devel@gnu.org; Sat, 21 Mar 2009 03:48:25 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:62065)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LkvwO-0000gk-Uu
	for grub-devel@gnu.org; Sat, 21 Mar 2009 03:48:25 -0400
Received: by ti-out-0910.google.com with SMTP id y8so798205tia.10
	for <grub-devel@gnu.org>; Sat, 21 Mar 2009 00:48:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=yoqwjD8NcObinMvg+2IXlOfSKMZVP82whGgN+5DMdqM=;
	b=Kc+Ukhw5YimN9hRKojDM5yZ9rTkgD+wbVJ+TLU+wrL0sELViJKFiNnsnHPdSRHU0jC
	Xax1oYiT39No3EC1Hx4Vyyx/Bp5zqNEMI0xKuH+suzSfYZnCqEJJoFpqY8pRXsf/7aXq
	TFIDyNhq66WUic/0PFpBO2DT8t5TqAFf2u/vM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Yh05VLlPqU+dk7utJfaU/7VbKsWGxDWitWd+0FAWXxz4DGFtTJMQLHWK9dcRErJ1zC
	hGHnjNRQ6TvfTW0lZSzJxNWir3Sd1DWAbiFTWPJl+8uXUJZVw9lYI82HulZKgv3XVgwZ
	721qlpR65o2YZKol4FciA2tNMFBQc36b8D07Q=
MIME-Version: 1.0
Received: by 10.110.69.5 with SMTP id r5mr2026109tia.44.1237621702791; Sat, 21 
	Mar 2009 00:48:22 -0700 (PDT)
In-Reply-To: <ca0f59980903180643h66ba2d2dk9e9a2932aad76d24@mail.gmail.com>
References: <ca0f59980903141227x2c6172g47a2f712af563cbc@mail.gmail.com>
	<20090315154002.GC24554@thorin>
	<ca0f59980903162254me9f2ac7v8bef8f6070cea1c@mail.gmail.com>
	<20090318101542.GC20072@thorin>
	<ca0f59980903180643h66ba2d2dk9e9a2932aad76d24@mail.gmail.com>
Date: Sat, 21 Mar 2009 15:48:22 +0800
Message-ID: <ca0f59980903210048i488466d5gda0f4a3b250a2c99@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] patch to compile grub2 in msys/mingw environment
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
X-List-Received-Date: Sat, 21 Mar 2009 07:48:30 -0000

Committed.

-- 
Bean


