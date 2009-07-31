Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWyfT-00058a-DV
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 16:25:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWyfR-000561-UH
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:25:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWyfN-0004ys-6m
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:25:29 -0400
Received: from [199.232.76.173] (port=42768 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWyfM-0004yb-Tw
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:25:25 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:64601)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MWyfM-0003PY-EG
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:25:24 -0400
Received: by mail-bw0-f222.google.com with SMTP id 22so1774952bwz.42
	for <grub-devel@gnu.org>; Fri, 31 Jul 2009 13:25:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=iG40ky4d9rhpFtEdBjc66DwVP8wpLUpuaokZO07L/Yw=;
	b=qKtv5bTZ39ib9c+2LlYtsvzXVoP13lhIrfAo2xAPzsGl6OPt5C+AY+6VbjluWUltnK
	ktQ4hPclnR53S35Q2dbzgBYdjw7CfkVuwBGJPko+C7zdTnq5IE/HuxBIMY5ZC+jj62Od
	MsyIsdqaN/sJDUEMWSN9fD8ffqBeqgJZM2a8M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Qu1ipMeyTsG5R6hRxw4O8dsWLRVuuOKAm5xDXypnkeoVoS9GWI/i5g4OxqK0PdyyJo
	uHaSf1GqDKQM47EyVeGWBDD1enDHVniHFn+HnozowwEUuEZPnT6xnpZJMpTlDbqxwD3l
	7gb2ILPbbhcN5KXTJWZENxwC2+JtL7r0IHUKk=
MIME-Version: 1.0
Received: by 10.204.124.19 with SMTP id s19mr3401289bkr.6.1249071924033; Fri, 
	31 Jul 2009 13:25:24 -0700 (PDT)
In-Reply-To: <d7ead6de0907311248v3314f2ffi1ed294ac133d29f4@mail.gmail.com>
References: <d7ead6de0906110851w2c309341p9f7dc20e9f82228f@mail.gmail.com>
	<d7ead6de0907161352n34fa7ce6se64416fead1a7b02@mail.gmail.com>
	<87ab2lwafk.fsf@xs4all.nl>
	<d7ead6de0907310239n800f88x92a83e06f46fb91c@mail.gmail.com>
	<d7ead6de0907311248v3314f2ffi1ed294ac133d29f4@mail.gmail.com>
Date: Fri, 31 Jul 2009 22:25:23 +0200
Message-ID: <d7ead6de0907311325w40276d49qae1c707ea3b9a27c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] nested partitions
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
X-List-Received-Date: Fri, 31 Jul 2009 20:25:30 -0000

On Fri, Jul 31, 2009 at 9:48 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
>>> What makes this experimental and dangerous? =A0Can you send in a patch
>>> that isn't?
>> Only that I touch core size
> *core functionality
>> and when I submitted it, it was only few
>> days old. Now I use it for over a month and haven't hit any problem
>> The typical case of the problem it solves is Solaris. When installed
>> on x86 its partition is subpartitioned. Because of that current grub
>> can't access its filesystem even if it's UFS or even when ZFS module
>> is loaded. sun_pc subpartitioning style will be a subject of separate
>> patch.
>
> The proble it doesn't solve is when 2 partition labels pretend to
> describe the same region. Solaris during install dd'es MBR to its
> partition that it subdivides in further paritions. This way the
> parition seems to have 2 valid subpartitioning tables. I think the
> most sane way to handle this is to introduce partition labels
> priority. Fortunately thanks to Bean we have priority-list handling
> function so it should increase the size of core for a lot. Numbers
> will be available when I test it.

Mainstream core with pc+fat+biosdisk: 26179 bytes
Core with nested parition support  with pc+fat+biosdisk: 26027 bytes
Core with nested parition support  with pc+bsdlabel+fat+biosdisk: 26392 byt=
es
As you can see core size decreases if no bsdlabel support is needed
but increases otherwise. Fortunately BSDs are unlikely to be on Reiser
or LVM (although may be on ZFS)
After additionally removing 'data' field w/o bsdlabel: 26000
After additionally removing 'data' field w/ bsdlabel: 26352
After additionally adding priority support w/o bsdlabel: 26006
After additionally adding priority support w/o bsdlabel: 26367

After additionally not inlining grub_partition_get_start w/o bsdlabel: 2602=
2
After additionally not inlining grub_partition_get_start w/ bsdlabel: 26363
So I prefer to let grub_partition_get_start inlined


--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


