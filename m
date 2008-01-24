Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI0mu-0005yE-GB
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 07:02:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI0ms-0005xL-8z
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:02:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI0mr-0005wi-A7
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:02:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI0mq-0005wW-VB
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:02:29 -0500
Received: from py-out-1112.google.com ([64.233.166.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JI0mq-000212-Fg
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:02:28 -0500
Received: by py-out-1112.google.com with SMTP id u52so251535pyb.1
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 04:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=SqtWPR9I+6dPXVRLkIiRoOjnklGxkW6DAzbTmPGIQDU=;
	b=ge99gEmiE0tbfyiMijx2sF5tonw7kScjE3awcaJ+ov07P2BwNli00GGFpEc8yTGvzCFQtmZ6NGBHlgmVjH8jNPw3Duhr2hMyx8OdF9798Y3Hj2CeSUVUC76C5rY7Duo1iNo/gZ0ffKKdoowIsZqWn4X7KaXxkR1LuMWWX60ucZA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AvkxCILQcfPujkToXIhl6Fw9TPGUDre99WatgdtN0v9svA7VZnqKIjlwK+IbXAIFuGJuqIoo42FBNliTYUVVRS6Ou9kCJx++rA+TZPPpuTA+QNFHRGozkXWEMn4eKh7Cjmz6KnSMRKaHeGAUIWy4+aO2zrwxO4wtGxG9sU3U8js=
Received: by 10.110.20.17 with SMTP id 17mr60849tit.45.1201176146379;
	Thu, 24 Jan 2008 04:02:26 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Thu, 24 Jan 2008 04:02:26 -0800 (PST)
Message-ID: <ca0f59980801240402g7b725aa0p463aefa24c95252b@mail.gmail.com>
Date: Thu, 24 Jan 2008 20:02:26 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87r6g7zkx3.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801111514r7198c934h2b6bafd1465bb4f@mail.gmail.com>
	<ca0f59980801112145o7dd6de5fy3972092ad201080b@mail.gmail.com>
	<ca0f59980801140912o56231ba1m370624854d132039@mail.gmail.com>
	<87d4rssu9h.fsf@xs4all.nl>
	<ca0f59980801231012y684cc181k712cb423c13d2064@mail.gmail.com>
	<87r6g7zkx3.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] PNG image reader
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
X-List-Received-Date: Thu, 24 Jan 2008 12:02:31 -0000

On Jan 24, 2008 4:29 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> > On Jan 23, 2008 6:36 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> >> > static grub_uint32_t
> >> > grub_png_get_dword (struct grub_png_data *data)
> >> > {
> >> >   grub_uint32_t r;
> >> >
> >> >   r = 0;
> >>
> >> Why this?
> >
> > just to make sure if grub_file_read fails, this function will return 0.
>
> It would better to do proper error handling.  This error is never
> picked up...  How about:
>
> static grub_err_t
> grub_png_get_dword (struct grub_png_data *data,  grub_uint32_t *val)
>
>

because grub_png_get_byte and grub_png_get_dword appear in many
places, checking every call is not efficient. i have added test in
critical place to ensure error will be caught. however, if you think
strict checking is necessary, i can make the change.


-- 
Bean


