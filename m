Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQNJN-0004Z3-2W
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 10:14:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQNJI-0004Tx-Su
	for grub-devel@gnu.org; Tue, 05 Aug 2008 10:14:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQNJF-0004NM-K9
	for grub-devel@gnu.org; Tue, 05 Aug 2008 10:14:47 -0400
Received: from [199.232.76.173] (port=35579 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQNJD-0004Ms-VL
	for grub-devel@gnu.org; Tue, 05 Aug 2008 10:14:44 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:32713)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KQNJA-0002lf-Rm
	for grub-devel@gnu.org; Tue, 05 Aug 2008 10:14:41 -0400
Received: by ti-out-0910.google.com with SMTP id u5so718449tia.10
	for <grub-devel@gnu.org>; Tue, 05 Aug 2008 07:14:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=74OIeFeuBREvfacbQZP7qfQ2ek0jwvz1D4T4ovPEcp4=;
	b=ZjnLI8vQTSR/YUCEV+5m2aswK6b0HUJo8CKUoy+UI0GDhAOou7AwDyzE6eswnbHyg3
	ht6g7bB+lcYuIbpB8Kh0H3yASscBgVYQ97RiAi+A6I6DsHXtk8KIk7+/ryKssAzNUdrY
	0zWeGzjp6MhG8z/099zYxnqSCW5H6LtCoSZ1I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=agJWnIeZRB2Wq8uupG6qDKSMnYauJPDu1J3VwqzTz+hHvgzn9NStjLL5IRV1ej/96c
	9kFu9IW/GiU7st+F2Y1FIbqNdXnys64xIJK1Z9nDPXpnBQUmfC8UvdlWgtNcZgaOBahZ
	YoKtb7waRf3/RCjTQPDf+Hx+CAZhMzce6VVTk=
Received: by 10.110.20.17 with SMTP id 17mr1041800tit.12.1217945677697;
	Tue, 05 Aug 2008 07:14:37 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 5 Aug 2008 07:14:37 -0700 (PDT)
Message-ID: <ca0f59980808050714r239985a4x47ec91c2fd7f965b@mail.gmail.com>
Date: Tue, 5 Aug 2008 22:14:37 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87wsivg355.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807250938k5632157l1ab12a89d1f74bab@mail.gmail.com>
	<87wsivg355.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Misc patches for grub2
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
X-List-Received-Date: Tue, 05 Aug 2008 14:14:50 -0000

On Tue, Aug 5, 2008 at 6:36 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Hi,
>
> Bean <bean123ch@gmail.com> writes:
>
>> This is a collection of miscellaneous patches, it includes:
>
> Please do not collect patches.  Independant changes can better go into
> independant patches.  Mails like this are easily overseen and so are
> important changes made by such patch.
>

ok, I'd remember this the next time, :-).

>> 1, move util/envblk.c to lib/envblk.c
>>
>> As envblk.c is used by module loadenv and tool grub-editenv, I think
>> it's better to move it to lib directory.
>
>
> For some reason I have some doubts about lib/.  But I do not have a
> better name in mind either.  What does belong in there?  Do you happen
> to have other names in mind as a suggestion? :-)

The files in this directory are used by both modules and utilities,
while files in util/ are only used by utilities.

I also sense that lib is a little strange, but I can't think of a
better name. Some alternative name could be: shared, common, helper.

>> 4. rename appleloader command to bootcamp
>>
>> The name appleloader may be a little confusing, bootcamp seems to be a
>> better choice.
>
> How about legacyloader or even legacy?  Isn't that what it does
> without actually using possibly trademarked names people are afraid of
> using?

There is a legacy boot protocol in efi, but apple doesn't use it.
Therefore, I think it's better to use a name to indicate that this is
apple related, to distinguish from the generic service.

-- 
Bean


