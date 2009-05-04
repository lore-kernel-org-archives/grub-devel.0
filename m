Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0rYJ-0008Mb-QB
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 02:21:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0rYI-0008MV-3t
	for grub-devel@gnu.org; Mon, 04 May 2009 02:21:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0rYD-0008MJ-Kg
	for grub-devel@gnu.org; Mon, 04 May 2009 02:21:21 -0400
Received: from [199.232.76.173] (port=51132 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0rYD-0008MG-CD
	for grub-devel@gnu.org; Mon, 04 May 2009 02:21:17 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:33800)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M0rYC-0008NW-Rp
	for grub-devel@gnu.org; Mon, 04 May 2009 02:21:17 -0400
Received: by ti-out-0910.google.com with SMTP id b6so385611tic.10
	for <grub-devel@gnu.org>; Sun, 03 May 2009 23:21:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=f+XZ4MKNEzXZfVrcFfUz7tUay0ToXXdf9SIFWuPmqsw=;
	b=aBd2RFYGWLm4RvL2+GinP044h21/iw1oN1YPwmDFOjTWYy6Lgc7YkP//Z+C8BvLSAr
	KYfS7quLmiI85Yxy6tqx0zDnpjz53mQN02HqMoFDPqvl+H5bo3tycU2doEcTUZ8l4gPg
	mbvtAtpgyP4izJQMWjbXT5bPOJmR08PIwKjM4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=g75Z/llgVvjT4wn9Do/odSF24TvxB/1BBtloXRNEAsZS6IXpgT4engkiIL6vcPXSX2
	L8avkwNwMoKTTCh0SK9NM21lBoQEz/U/Eus9Z1srJAF5VmBR9qli6cv3w4jJcXQeNLtY
	meyYSqwzYjyOkf312YTOnoz4ll4dV12L+DiyY=
MIME-Version: 1.0
Received: by 10.110.39.20 with SMTP id m20mr414076tim.42.1241418072995; Sun, 
	03 May 2009 23:21:12 -0700 (PDT)
In-Reply-To: <d7ead6de0905031718s512cbc60m2919f23d3e252420@mail.gmail.com>
References: <ca0f59980904201411s199f15d9x2de2d9f4436e9ff2@mail.gmail.com>
	<ca0f59980904262333i615b332du8bdb915fdb541897@mail.gmail.com>
	<d7ead6de0904271113i68b4cfabl33479107fa0068f7@mail.gmail.com>
	<ca0f59980904271258t3b9c9c15wce91911f8201018c@mail.gmail.com>
	<d7ead6de0905031718s512cbc60m2919f23d3e252420@mail.gmail.com>
Date: Mon, 4 May 2009 14:21:12 +0800
Message-ID: <ca0f59980905032321i71177807r662d9ceba2635967@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Use symbol database to maintain module dependence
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
X-List-Received-Date: Mon, 04 May 2009 06:21:22 -0000

On Mon, May 4, 2009 at 8:18 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> On Mon, Apr 27, 2009 at 9:58 PM, Bean <bean123ch@gmail.com> wrote:
>>
>> On Tue, Apr 28, 2009 at 2:13 AM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>> > symdb code seems to duplicate your list code. Perhaps you could reuse
>> > the
>> > file from kernel thus making maintaining easier
>>
>> Hi,
>>
>> I'm planning to use kern/list.c at first, but there is some issue.
>> list.c uses grub_strcmp, which means we need to add kern/misc.c as
>> well. But kern/misc.c uses environment and terminal output, etc. I end
>> up adding a lot of unrelated stuff just to satisfy the dependence. So
>> perhaps it'd be better to keep it simple for now.
>
> why not just do
> int
> grub_strcmp (....)
> {
> =A0 return strcmp(...);
> }
> like it's done it other utils?
>>
>>

Hi,

Or perhaps just define macro in header files:

#ifdef GRUB_UTIL
#define grub_strcmp strcmp
#endif

I remember grub legacy used to do this.

>> A better solution is to move the string function to a separate source
>> file, such as kern/string.c. But this is the subject of another patch.
>
> Also now I'm looking into compiling of grub2 with Apple's gcc and binutil=
s
> and this patch makes this easier. Was it done in perspective of compiling
> with Apple's tools? Do you work on this? If you do we could share the eff=
ort

My original plan for this patch is to lay the foundation for external
module support. I haven't try the apple build tools yet. In fact, I
scratched osx in testing sometime ago, and having find the time to
reinstall it yet.

>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Bean


