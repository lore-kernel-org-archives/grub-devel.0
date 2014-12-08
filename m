Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xxrbj-0007tN-Dw
	for mharc-grub-devel@gnu.org; Mon, 08 Dec 2014 01:15:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53523)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xxrbg-0007sx-BM
	for grub-devel@gnu.org; Mon, 08 Dec 2014 01:15:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xxrbf-0003ZX-6d
	for grub-devel@gnu.org; Mon, 08 Dec 2014 01:15:40 -0500
Received: from mail-qc0-x22f.google.com ([2607:f8b0:400d:c01::22f]:57465)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xxrbf-0003ZT-0q
	for grub-devel@gnu.org; Mon, 08 Dec 2014 01:15:39 -0500
Received: by mail-qc0-f175.google.com with SMTP id b13so3457672qcw.6
	for <grub-devel@gnu.org>; Sun, 07 Dec 2014 22:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=otjhB4ljY4JwOAoj/UuF8T6f7KHxh+SQcVLmhpFYF7s=;
	b=wfSCpRrmDfBrbDxd2RnaSr+hPrJ6URtgky9+LGZdgfYMMWIk31DGrXyvXN5rK5ah35
	ZUki8kOvLBKG+SK9C7v18SwGgu4gFhf4GzYlij8gsEfVT4vuhe4pYuCHTPaqjbU1/pG9
	FkEQIck7WN/4gsm4Xe3ruNNj/Dsp/NjVzRIYMO5GfzvZ/NLq0i25gAfYLRfrJjPYBGh9
	5LO34wUA0Zm7vbcwse9aghZ8II5XheqDfecUHjuqYPNvK6tJTgOW9pfClvdjB5AHp9wi
	VnovpdB9U8XVKwBw+9L6uDTVDGLxePuSHo36kFKETRSRiTfA1fyf2CtfAoXEzdLwSoes
	dtYw==
MIME-Version: 1.0
X-Received: by 10.224.4.197 with SMTP id 5mr50245414qas.74.1418019338664; Sun,
	07 Dec 2014 22:15:38 -0800 (PST)
Received: by 10.140.225.197 with HTTP; Sun, 7 Dec 2014 22:15:38 -0800 (PST)
In-Reply-To: <5484C7CC.7000909@gmail.com>
References: <20141128224703.1a354f3b@opensuse.site>
	<5484C7CC.7000909@gmail.com>
Date: Mon, 8 Dec 2014 09:15:38 +0300
Message-ID: <CAA91j0WQY8B5Hwnagh0NRvvBJBKKtW8KjOWfybSM1Oa31_cMBA@mail.gmail.com>
Subject: Re: Coverity project for GRUB
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22f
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
X-List-Received-Date: Mon, 08 Dec 2014 06:15:41 -0000

On Mon, Dec 8, 2014 at 12:34 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 28.11.2014 20:47, Andrei Borzenkov wrote:
>> I set up Coverity project:
>> https://scan.coverity.com/projects/3406?tab=3Doverview
>>
>> There are quite a few of false positives caused by
>> grub_fshelp_find_file, but otherwise it does find real bugs. There are
>> slightly above 300 incidents in total.
>>
>> I myself build it for i386-pc; if you have possibilities to submit
>> builds for other platforms would be great. We probably need some
>> agreement on how to name build versions.
>>
> I was unable to access it.

I think you need account. It accepts github credentials which I used;
otherwise you may need to sign up.

>                                        Could you post the list of warning=
s to the list?

Not sure if this will be that simple ... it provides rather
comprehensive GUI that explains why it thinks there is an error (with
back references to code etc). Simple issue export really lacks all of
this background.

