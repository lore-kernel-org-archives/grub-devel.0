Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mr7Nn-0005di-CO
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 05:46:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mr7Nl-0005dC-EG
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:46:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mr7Nk-0005cj-Go
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:46:28 -0400
Received: from [199.232.76.173] (port=45470 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mr7Nk-0005cd-24
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:46:28 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:2688)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mr7Nj-0003BM-J6
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:46:27 -0400
Received: by fg-out-1718.google.com with SMTP id 22so762044fge.12
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 02:46:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=76PdqkXhkgToFH7V145KCbPJNdwUTyhC8r23sLjshTM=;
	b=PhLWFmQACZRxyHiJyAdXHTikkKXl/O4vHPd3gTHqwNTQDiZPjqAJodcf1wzb29s5dK
	fVP3Cy4mDaEO0gClB0SdJP7D6eXzSGJ4jjSOMzZJtxSHQcA7GOBlGX08sbdriV/xk6Tb
	nBtm7I0EdaWA6OnqFdeUU69qcCTitODbKwiIA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=x6/442pOfPhxK7Xl6gCCQzd9zELZXhr2J6e1/wZCvvI31QqQIZ4SP1+c2yBJN31xvF
	plGHfJqktva4xY5NJLK0rfZCopJijqlXUfz+vM2VTI8xV1nbNEIhRdb5xSLhaOnjS4Tv
	3R3ZNQZ+G1CIMeJYYeou3OaBydo5HSVt5Xqlo=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.251.40 with SMTP id y40mr774890fgh.57.1253871986670; Fri, 
	25 Sep 2009 02:46:26 -0700 (PDT)
In-Reply-To: <ca0f59980909250212o198b66aeo519690e0a4ff9471@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
	<a5d587fb0909240020t3f8ca6e3h8360c3b89a4e449e@mail.gmail.com>
	<ca0f59980909240151s741421b1wcceac97ee14eb89@mail.gmail.com>
	<a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
	<ca0f59980909240331u3ec9b3b8ob5a2c15a79640035@mail.gmail.com>
	<a5d587fb0909241500wed0bdadi21f9fa711b7347cf@mail.gmail.com>
	<ca0f59980909250100w1069383dw9c0cbef2a63a5216@mail.gmail.com>
	<a5d587fb0909250200o2361d493oae57d31fa4091504@mail.gmail.com>
	<ca0f59980909250212o198b66aeo519690e0a4ff9471@mail.gmail.com>
Date: Fri, 25 Sep 2009 11:46:26 +0200
X-Google-Sender-Auth: 33349806de64ac4a
Message-ID: <a5d587fb0909250246k26d32f47kb6b13e4a15016cb@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Fri, 25 Sep 2009 09:46:30 -0000

2009/9/25 Bean <bean123ch@gmail.com>:
> On Fri, Sep 25, 2009 at 5:00 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> If I understand it correctly this means that a panel is a bunch of
>> cells which are laid out horizontally and at some random point (but at
>> most after max_columns cells) a row break is inserted and the later
>> cells start in a new row.
>>
>> I would prefer a more deterministic approach: the panel is either one
>> column or one row (vertical or horizontal).
>> This should cover the common cases, real tables are seldom needed.
>
> Hi,
>
> But max_columns can cover both case,
>
> max_columns =3D 1
> one column
>
> max_columns =3D 1000 =C2=A0(or any big number)
> one row, we could also use special number -1 to indicate infinite
> number of widgets.
>

OK, it does but it is quite confusing way of achieving that.

What do the other possible values give you, though?

If I set max_colums to 3 then I get rows of 1-3 cells,
non-deterministically. I can't say  in what row or column a particular
cell will be. Is such layout useful for anything?

Thanks

Michal


