Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXFvO-0004zJ-Fy
	for mharc-grub-devel@gnu.org; Sat, 01 Aug 2009 10:51:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXFvM-0004yW-85
	for grub-devel@gnu.org; Sat, 01 Aug 2009 10:51:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXFvJ-0004yI-Tn
	for grub-devel@gnu.org; Sat, 01 Aug 2009 10:51:02 -0400
Received: from [199.232.76.173] (port=43352 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXFvJ-0004yF-NK
	for grub-devel@gnu.org; Sat, 01 Aug 2009 10:51:01 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:14125)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MXFvJ-0005IB-9k
	for grub-devel@gnu.org; Sat, 01 Aug 2009 10:51:01 -0400
Received: by fg-out-1718.google.com with SMTP id l26so717189fgb.7
	for <grub-devel@gnu.org>; Sat, 01 Aug 2009 07:50:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=jPlKyqkk7Imx5aqel+RQtbijwfRAoOqKpXs7Z3QCebM=;
	b=tjP+cbacjzSexcV2nej05C7OOPL07r+IPQcos+gcOCUNnIZ8sKknzNR1LQ6WFLfLuU
	55rpEr6q70hnwefRLXH75B9gjMsnGLc3VQtM/uthoce0Gc2nefMCFnfXRV3cwxdXbWB7
	ne5OFnknb34mvlyqm5GMwMJxHpK5+pvn1AG2A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=M+KzspYDBIegv1WukRNW8k+/tm9wGzLLj3BgLP/tr0CYSXxi4MXvWG6k8LxKov8jN9
	8e/U4wmyn9LLZaUR9orXH86dZC+7pZbutITv9VwJrz9r70/CnbWDGZ9Qe9lA9jOfgxcH
	iwkEUlBCNT92vy9iJ1ZrxLuGDc4o1LSGq6ctQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.25.19 with SMTP id 19mr1235857fgy.71.1249138259698; Sat, 01 
	Aug 2009 07:50:59 -0700 (PDT)
In-Reply-To: <20090801144101.GA23133@thorin>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907230252h5472c9fbo8796885202339ecf@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090728175052.GD32726@thorin>
	<d7ead6de0907281421v1d9188a9mc08a12aacabc7622@mail.gmail.com>
	<20090731160039.GE14675@thorin>
	<d7ead6de0907311331v416d0809o7593c2b6b94de7ac@mail.gmail.com>
	<20090801144101.GA23133@thorin>
Date: Sat, 1 Aug 2009 16:50:59 +0200
X-Google-Sender-Auth: dfad49179b6d3430
Message-ID: <a5d587fb0908010750h36ba5e6bi93f747dbf9acdec8@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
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
X-List-Received-Date: Sat, 01 Aug 2009 14:51:04 -0000

2009/8/1 Robert Millan <rmh@aybabtu.com>:
> On Fri, Jul 31, 2009 at 10:31:07PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> > Well, that fits the definition of backend.
>> >
>> But there are other backends too - network backend, opengl backend, ...
>> Framebuffer is a term often used to designated memory ranged which is
>> mapped to the screen.
>
> Ok then. =C2=A0I think I got confused by the common usage of this term, w=
hich
> often refers to the whole thing. =C2=A0I'm fine with it, as long as it's =
used
> consistently.

Yes, I can agree with "framebuffer" being used for the memory storing
the display data, X has fb library, many other graphics libraries have
bf handling routines but the most well known one is the Linux
"framebuffer console" - the console using the Linux framebuffer
library.

>
>> May we stop discussing about names and rather either commit or discuss
>> technical details?
>
> Names are very important. =C2=A0When someone who's not familiar with the =
code
> is trying to figure it out, if the name of a function or an interface
> inmediately evokes an idea of what it does, that person won't have to
> check. =C2=A0It makes working with GRUB much more efficient.
>

For me backend is just something generic that can do just about
anything (even compilers have a backend) but framebuffer evokes the
thought of rectangular memory area storing the picture shown on the
screen.

Thanks

Michal


