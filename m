Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZvpO7-00082Y-JO
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 11:33:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46391)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZvpO1-0007vN-OM
	for grub-devel@gnu.org; Mon, 09 Nov 2015 11:33:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZvpNw-0006kK-3E
	for grub-devel@gnu.org; Mon, 09 Nov 2015 11:33:41 -0500
Received: from mail-oi0-x229.google.com ([2607:f8b0:4003:c06::229]:34568)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZvpNv-0006jo-UR
	for grub-devel@gnu.org; Mon, 09 Nov 2015 11:33:36 -0500
Received: by oies6 with SMTP id s6so59627908oie.1
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 08:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=ANxwW1jr4S6w95Xf9YMzBkRqamhZClZWkIIz9DfYfrI=;
	b=eW67V6bu66SPnI/nzR9q4p5eofHhG+ljYFy/K70AJpegYUl9fLQTUB53pMS8rHHm8x
	qX5l8zuJG09GKge1ZsF5spm3D3VZhoGTzJBsQ8je9zSjhhf0gKtVULXRQ7uIjY2u5ygO
	GGaOgXG15kOcRAKFpeeecmCIaAdExeY5K7JDWYYmy00r8LYOuTZFzU4ixHzMOQ+MmnPu
	QpArPSkD/3hdSSkOXaVjldBIb6oFH4ZfdR1uLpf0u81DC5IAJ/SpE8f0ZIlp7M4EOJ/f
	1edh0DzKCmfLkJBuBHbIsHbX0faLX1gdgBRCaiT+oxUXAVJbw9gXTiOowt9IoavJ44lB
	c0sg==
X-Received: by 10.202.220.212 with SMTP id t203mr16401205oig.73.1447086815284; 
	Mon, 09 Nov 2015 08:33:35 -0800 (PST)
MIME-Version: 1.0
Received: by 10.202.55.65 with HTTP; Mon, 9 Nov 2015 08:33:15 -0800 (PST)
In-Reply-To: <CAEaD8JM6wAb9fE2Uwmkg3mC2Mn-QCwZiiBa6KYCpLQYdm+VWSQ@mail.gmail.com>
References: <1447032789-17670-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<56407989.50903@gmail.com>
	<CABaM_XtSc99NDU=nyxGXgvO5Ff5rCdm5_oPMOhvK5afh+ohSQA@mail.gmail.com>
	<CAEaD8JM6wAb9fE2Uwmkg3mC2Mn-QCwZiiBa6KYCpLQYdm+VWSQ@mail.gmail.com>
From: Paulo Flabiano Smorigo <pfsmorigo@gmail.com>
Date: Mon, 9 Nov 2015 14:33:15 -0200
Message-ID: <CABaM_Xs4g4tbCPFFK8fJGT=6+z+wEy6o9KmpEwEXyxzSrUL53w@mail.gmail.com>
Subject: Re: [PATCH] ofdisk: allocate space for vscsi table
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Nov 2015 16:33:46 -0000

On Mon, Nov 9, 2015 at 10:03 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> Le 9 nov. 2015 1:00 PM, "Paulo Flabiano Smorigo" <pfsmorigo@gmail.com> a
> =C3=A9crit :
>>
>> On Mon, Nov 9, 2015 at 8:46 AM, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
>> <phcoder@gmail.com> wrote:
>> > On 09.11.2015 02:33, Paulo Flabiano Smorigo wrote:
>> >> +      /* 64 entries should be enough */
>> >> +      table_size =3D sizeof (grub_uint64_t) * 64;
>> > Can we do something better than assuming a particular upper limit? You
>> > don't even pass this limit to the function in any way. You basically g=
et
>> > a buffer overflow. Should we perhaps pass the limit in nentries? Or do
>> > something similar?
>>
>> For sas there is an input attribute called max that I use as an upper
>> limit. AFAIK, vscsi method doesn't have it. nentries is a output
>> attribute.
>>
>> I'll investigate it.
>>
> Can't we just properly free returned memory? Or perhaps even just tolerat=
e
> the leak and only ensure that it happens only once per controller per GRU=
B
> run?

Talked to the Open firmware team and we don't need to allocate the
space. The vscsi implementation takes care of all of the memory
management. The result of the call stays in a reserved memory and is
never freed.

For vscsi-report-luns method there are no input values.

So, this patch isn't necessary. Should I put this info as a comment in the =
code?

>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

