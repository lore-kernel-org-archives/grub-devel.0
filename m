Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KU1OE-0007wQ-Se
	for mharc-grub-devel@gnu.org; Fri, 15 Aug 2008 11:38:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KU1OD-0007wC-Cw
	for grub-devel@gnu.org; Fri, 15 Aug 2008 11:38:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KU1OC-0007w0-JW
	for grub-devel@gnu.org; Fri, 15 Aug 2008 11:38:56 -0400
Received: from [199.232.76.173] (port=47054 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KU1OC-0007vx-FW
	for grub-devel@gnu.org; Fri, 15 Aug 2008 11:38:56 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:41671)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KU1OC-0001jI-6V
	for grub-devel@gnu.org; Fri, 15 Aug 2008 11:38:56 -0400
Received: by ti-out-0910.google.com with SMTP id u5so454342tia.10
	for <grub-devel@gnu.org>; Fri, 15 Aug 2008 08:38:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Ga6BeacrqZSL3TbjM1AopMHfaB4+nyQKeHEz4sM0XSs=;
	b=xCAoaKDTc6DAzjoAhmKTWSarzSNiaMq2bSGmLN7VQXAEwRqo05NDxx8Voc9o3uu4bP
	+XUCeTvpmzSfRAO9HaF70oD4NSJs0Ss5D8vCo+jiaYgYtq7T6ri0HBCwarVcFwrjl7MA
	mU6ShikLxwLDy7W9rVGsMfQb6kGIhMkYSy1T4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=BfoMTk99GcS2r4LT5A7t226bgz6waqxUpbQQEeK40FwVNB2IWUOb23zs8mlKPlTLPO
	1hL1MhzrCAj0MKuShN3iComRBgrcFhPR/EayJ4I7hx4Rxj47J7mDiS+6rTOHZdPcG4FZ
	5ulVV1zFB/ecEA/yOguO+LQar7U7COf88aqyI=
Received: by 10.110.31.5 with SMTP id e5mr2550571tie.1.1218814734183;
	Fri, 15 Aug 2008 08:38:54 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 15 Aug 2008 08:38:53 -0700 (PDT)
Message-ID: <ca0f59980808150838n2ce15dbfhc793f18f6b8e4a4c@mail.gmail.com>
Date: Fri, 15 Aug 2008 23:38:53 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8763q59q2n.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>
	<87zlnkd9w8.fsf@xs4all.nl>
	<ca0f59980808110406qf4c2d5fg1ab57da272c3481b@mail.gmail.com>
	<87zlnj6z28.fsf@xs4all.nl>
	<ca0f59980808121013w63eb6673i787bce508e498b0a@mail.gmail.com>
	<877ialdhtz.fsf@xs4all.nl>
	<ca0f59980808121846r7ea2eb6fg3771dcbecbba116e@mail.gmail.com>
	<8763q59q2n.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Fri, 15 Aug 2008 15:38:57 -0000

On Wed, Aug 13, 2008 at 6:17 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Hi,
>
> Bean <bean123ch@gmail.com> writes:
>
>>
>> Oh, please take a look at my other post "Idea: implementation of the
>> password command",  it sugguest to implement password with hooks, for
>> example, reading $GET_PASSWORD would prompt the user for password and
>> return the encrypted form.
>>
>> BTW, I'm thinking perhaps it's better to move the hook function from
>> datetime.mod to datehook.mod, and datetime.mod only contain
>> grub_get_datetime, grub_set_datetime, grub_get_weekday and
>> grub_get_weekday_name. Module like date.mod only need the datetime
>> functions, it's a little wired to install the hook as a side effect.
>
> Fine for me :-)

Committed.

-- 
Bean


