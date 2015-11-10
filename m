Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZwIOU-0005Gv-9c
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2015 18:32:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49785)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZwIOR-0005Gn-3p
	for grub-devel@gnu.org; Tue, 10 Nov 2015 18:32:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZwIOP-00065P-Uv
	for grub-devel@gnu.org; Tue, 10 Nov 2015 18:32:03 -0500
Received: from mail-oi0-x234.google.com ([2607:f8b0:4003:c06::234]:33992)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1ZwIOP-00065K-QU
	for grub-devel@gnu.org; Tue, 10 Nov 2015 18:32:01 -0500
Received: by oies6 with SMTP id s6so7325470oie.1
	for <grub-devel@gnu.org>; Tue, 10 Nov 2015 15:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=USbV48EfsNBmaUfbP3LjONgsA6NKJX5vTxtw2T8dfbw=;
	b=0ULT/BIp64yjk9Pl5V4KfLjWb5n+MwQqFZNYmINsOz3GqrZ6bWR6BFen/Mov8MKOfj
	KEAzVBycxy6DOTFLTV2cGoPCqSm1yOJWAeIMv1PYVq4+JCFNkFfRzwt26EcyxerkpaWE
	62YMrewtOw+iF6caOnAF6PNixExI8FlYp+b8p+A3b5ZWQqHBgoRyS1+4GZs7BKuoTf/k
	8pnhqhzmh3fs5v7yXdN4N0yIYPOt0JcbVAhJiY45D7ayBfaJ6iJU+UEVS/PLbr/JTPSD
	CmzhEFT3T2VqASa1d7ShIfxgbqOGceuMkitomQMbefNPzY9VYPMNQ5LXiUxpsGbT4UPS
	lJ+g==
X-Received: by 10.202.220.212 with SMTP id t203mr3155850oig.73.1447198321221; 
	Tue, 10 Nov 2015 15:32:01 -0800 (PST)
MIME-Version: 1.0
Received: by 10.202.55.65 with HTTP; Tue, 10 Nov 2015 15:31:41 -0800 (PST)
In-Reply-To: <CAEaD8JPLYMNrAfVR_OCrgY45JPFutsmzfDusCmAOqAqhnqVfrA@mail.gmail.com>
References: <1447032789-17670-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<56407989.50903@gmail.com>
	<CABaM_XtSc99NDU=nyxGXgvO5Ff5rCdm5_oPMOhvK5afh+ohSQA@mail.gmail.com>
	<CAEaD8JM6wAb9fE2Uwmkg3mC2Mn-QCwZiiBa6KYCpLQYdm+VWSQ@mail.gmail.com>
	<CABaM_Xs4g4tbCPFFK8fJGT=6+z+wEy6o9KmpEwEXyxzSrUL53w@mail.gmail.com>
	<CAEaD8JPLYMNrAfVR_OCrgY45JPFutsmzfDusCmAOqAqhnqVfrA@mail.gmail.com>
From: Paulo Flabiano Smorigo <pfsmorigo@gmail.com>
Date: Tue, 10 Nov 2015 21:31:41 -0200
Message-ID: <CABaM_Xu3o3YwE3PDBJzCfZBg7x7gkO_b4_gSpxESWcfwf6PG8A@mail.gmail.com>
Subject: Re: [PATCH] ofdisk: allocate space for vscsi table
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::234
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
X-List-Received-Date: Tue, 10 Nov 2015 23:32:04 -0000

On Mon, Nov 9, 2015 at 2:49 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> Le 9 nov. 2015 5:34 PM, "Paulo Flabiano Smorigo" <pfsmorigo@gmail.com> a
> =C3=A9crit :
>>
>> On Mon, Nov 9, 2015 at 10:03 AM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>> >
>> > Le 9 nov. 2015 1:00 PM, "Paulo Flabiano Smorigo" <pfsmorigo@gmail.com>=
 a
>> > =C3=A9crit :
>> >>
>> >> On Mon, Nov 9, 2015 at 8:46 AM, Vladimir '=CF=86-coder/phcoder' Serbi=
nenko
>> >> <phcoder@gmail.com> wrote:
>> >> > On 09.11.2015 02:33, Paulo Flabiano Smorigo wrote:
>> >> >> +      /* 64 entries should be enough */
>> >> >> +      table_size =3D sizeof (grub_uint64_t) * 64;
>> >> > Can we do something better than assuming a particular upper limit?
>> >> > You
>> >> > don't even pass this limit to the function in any way. You basicall=
y
>> >> > get
>> >> > a buffer overflow. Should we perhaps pass the limit in nentries? Or
>> >> > do
>> >> > something similar?
>> >>
>> >> For sas there is an input attribute called max that I use as an upper
>> >> limit. AFAIK, vscsi method doesn't have it. nentries is a output
>> >> attribute.
>> >>
>> >> I'll investigate it.
>> >>
>> > Can't we just properly free returned memory? Or perhaps even just
>> > tolerate
>> > the leak and only ensure that it happens only once per controller per
>> > GRUB
>> > run?
>>
>> Talked to the Open firmware team and we don't need to allocate the
>> space. The vscsi implementation takes care of all of the memory
>> management. The result of the call stays in a reserved memory and is
>> never freed.
>>
>> For vscsi-report-luns method there are no input values.
>>
>> So, this patch isn't necessary. Should I put this info as a comment in t=
he
>> code?
>>
> Sure, add this as a comment

Done. Commit ID: a50dbb743e53e5e643f27daa84261e6e9d7747c1

>> >> >
>> >> >
>> >> > _______________________________________________
>> >> > Grub-devel mailing list
>> >> > Grub-devel@gnu.org
>> >> > https://lists.gnu.org/mailman/listinfo/grub-devel
>> >> >
>> >>
>> >> _______________________________________________
>> >> Grub-devel mailing list
>> >> Grub-devel@gnu.org
>> >> https://lists.gnu.org/mailman/listinfo/grub-devel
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

