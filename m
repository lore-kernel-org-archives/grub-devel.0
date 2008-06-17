Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8d57-0000wn-0m
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 11:26:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8d55-0000wi-1E
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:26:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8d53-0000wR-0t
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:26:45 -0400
Received: from [199.232.76.173] (port=38334 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8d52-0000wO-RE
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:26:44 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:55341)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8d52-0005JL-BU
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:26:44 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1857835tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 08:26:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=wal/80BZO2WfALUX2D+vOvRe3R3CqiGmuiPvOcSDSpI=;
	b=eixPbWjSEJfrGAM1FzgbP6U0JblNLfwZDDzS3PhFkFRCeX0mUHjxTRuKH3Fh6BSjsj
	v1oIOo9szjl4iQd4DGmRxFhDOqDU0wn3iTz6O6SLevU3k7t/+PpHyOitAbMq0f/95qEJ
	L6zpIhNzgL0U7uMoYYqukm7ygZuKCqcah9mL0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=PW1nUOdj/wTaUtAcAOOpSr/tTvAy48SUgpvWkWRXWejJKSPekajYuKlQLNpb+tKiw+
	RN9ev30194xiHixkrpEsKERKtlzmQ8YrmycIge6hgZjx5fnw3B3TpqdPUz0kAvk7lfn8
	peByltn7O80V1rKC8xZC7+Auef0AxXVl+Oa4I=
Received: by 10.110.20.17 with SMTP id 17mr5506462tit.12.1213716402559;
	Tue, 17 Jun 2008 08:26:42 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 08:26:42 -0700 (PDT)
Message-ID: <ca0f59980806170826t6877a541saf4b89de555eb3c6@mail.gmail.com>
Date: Tue, 17 Jun 2008 23:26:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080617151708.GA7284@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
	<20080614113703.GA5636@thorin>
	<ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
	<1213594807.5323.8.camel@dv>
	<ca0f59980806160725w641afa7cpecd1f428ef1840dc@mail.gmail.com>
	<20080616103345.z8afx71pssscs4oo-cebfxv@webmail.spamcop.net>
	<ca0f59980806170721t61ce9ceep3c262efe2d693250@mail.gmail.com>
	<20080617151708.GA7284@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Tue, 17 Jun 2008 15:26:47 -0000

On Tue, Jun 17, 2008 at 11:17 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Jun 17, 2008 at 10:21:43PM +0800, Bean wrote:
>>
>> Hi,
>>
>> Oh, this problem is caused by grub_ofconsole_setcursor. Open Hackware
>> doesn't like the cursor-on call, if I comment it out, it will continue
>> to run until the "out of memory" error.
>
> We could have a flag in kern/ieee1275/cmain.c for this.  There's a stanza for
> Open Hackware already.

Hi,

That flag is not enough, actually, Open Hackware don't support
interpret command at all, perhaps we need to a new flag
GRUB_IEEE1275_FLAG_CANNOT_INTERPRET.

-- 
Bean


