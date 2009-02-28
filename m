Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LdHx8-0005T4-1L
	for mharc-grub-devel@gnu.org; Sat, 28 Feb 2009 00:41:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LdHx6-0005Rt-1w
	for grub-devel@gnu.org; Sat, 28 Feb 2009 00:41:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LdHx5-0005Qs-40
	for grub-devel@gnu.org; Sat, 28 Feb 2009 00:41:31 -0500
Received: from [199.232.76.173] (port=49883 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LdHx4-0005Qa-TN
	for grub-devel@gnu.org; Sat, 28 Feb 2009 00:41:30 -0500
Received: from ti-out-0910.google.com ([209.85.142.185]:63775)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LdHx4-0001RO-6Y
	for grub-devel@gnu.org; Sat, 28 Feb 2009 00:41:30 -0500
Received: by ti-out-0910.google.com with SMTP id j3so1827307tid.10
	for <grub-devel@gnu.org>; Fri, 27 Feb 2009 21:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=eJAD9+lpIqAOj6SkZwnGZbWHh3yGs1bDfipUg/1pmRw=;
	b=PUT6GD34ick/ZgYtmo52j21Mp2SBBy7yn1pw1yC6u6cGn+OjVf86nBIVF2ClwDxRlR
	NUa12b50RNJS5ID0JN9d1VdrGSzs2WDL832j1QMKa5/mXjlFIFeXVD1LU1cPIpZ5Jliq
	CdAFhquVxNeOX0Sc9rXUl0fVlD+20kXk3+sX4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=e/739BD1OsPgXb+knFp/GMsRe4JEGGYXBZLH8RVMWSh7mZGNltCu5v4XloZDuvhvDc
	m95M+XsybvehYA99t94uJt8VGZqjnTe/+PAZZHsTgHPpL11nLHvRkQhQTfySEe89mOuB
	ol0eCP+QUQ9HarPFHEvApoH0tCg3MXLgjp1e0=
MIME-Version: 1.0
Received: by 10.110.43.18 with SMTP id q18mr5027433tiq.3.1235799688535; Fri, 
	27 Feb 2009 21:41:28 -0800 (PST)
In-Reply-To: <20090227195422.GB31629@thorin>
References: <ca0f59980902120401y1c4f0bd3ga60c9e0962c56d40@mail.gmail.com>
	<ca0f59980902140646n416175cbi3e1c6355948463d7@mail.gmail.com>
	<1234624271.3443.2.camel@fz.local>
	<ca0f59980902140728q1e3907c2m5f975519319499dd@mail.gmail.com>
	<4997C512.8040808@nic.fi>
	<ca0f59980902150058o7e830b37r3c9731f21e33f193@mail.gmail.com>
	<ca0f59980902150714k216951dfu2983bcd7de7cf294@mail.gmail.com>
	<20090227195422.GB31629@thorin>
Date: Sat, 28 Feb 2009 13:41:28 +0800
Message-ID: <ca0f59980902272141h2c4c8320o961c967eb2c688ef@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Handler support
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
X-List-Received-Date: Sat, 28 Feb 2009 05:41:32 -0000

On Sat, Feb 28, 2009 at 3:54 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Feb 15, 2009 at 11:14:18PM +0800, Bean wrote:
>> diff --git a/conf/sparc64-ieee1275.rmk b/conf/sparc64-ieee1275.rmk
>> index 640ceda..18c108e 100644
>> --- a/conf/sparc64-ieee1275.rmk
>> +++ b/conf/sparc64-ieee1275.rmk
>
> Don't bother updating sparc64-ieee1275.rmk, it's completely broken by now=
.
>
>> =A0void
>> =A0grub_term_register_input (grub_term_input_t term)
>> =A0{
>> - =A0term->next =3D grub_term_list_input;
>> - =A0grub_term_list_input =3D term;
>> - =A0if (! grub_cur_term_input)
>> - =A0 =A0grub_term_set_current_input (term);
>> + =A0grub_handler_register (&grub_term_input_class, GRUB_AS_HANDLER (ter=
m));
>> =A0}
>
> Is grub_handler_register() always used this way? =A0Perhaps it should be
> inline.

Hi,

Good point. In fact, I change all occurrence of
grub_term_register_input to grub_handler_register previously, but
considered the amount of code to change, I decide to provide the
wrapper function grub_term_register_input. Using inline function would
utilize the new handler infrastructure while retaining code
compatibility.

--=20
Bean


