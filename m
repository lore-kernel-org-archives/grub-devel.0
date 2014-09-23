Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XWDv5-0007O5-HW
	for mharc-grub-devel@gnu.org; Mon, 22 Sep 2014 20:25:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53891)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michael.marineau@coreos.com>) id 1XWDv2-0007Nq-Gq
	for grub-devel@gnu.org; Mon, 22 Sep 2014 20:25:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michael.marineau@coreos.com>) id 1XWDv1-0006LC-Mn
	for grub-devel@gnu.org; Mon, 22 Sep 2014 20:25:24 -0400
Received: from mail-wi0-x230.google.com ([2a00:1450:400c:c05::230]:41745)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michael.marineau@coreos.com>) id 1XWDv1-0006KG-7v
	for grub-devel@gnu.org; Mon, 22 Sep 2014 20:25:23 -0400
Received: by mail-wi0-f176.google.com with SMTP id fb4so3908321wid.15
	for <grub-devel@gnu.org>; Mon, 22 Sep 2014 17:25:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=T2GuLSg3OtutTtMnEOTtBZcaejTX1a/JH/iJ3AhxGo0=;
	b=lMWMw4+bVwJ/dy0r64e2cAuIV+SqYvqfwKl7vHQqwqbcq3ieQFv6BZmVqD9ce1qAPn
	QdKMZslNMor89tDKz3yT9JOFko53MuhLwZ5/WXsJYOlYo/DNDW3M+n9WgBUM3H29Odn0
	oaDJyDfR7HtT7Anh3WtELuzibZQjbLzfvf0Ms=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=T2GuLSg3OtutTtMnEOTtBZcaejTX1a/JH/iJ3AhxGo0=;
	b=eOvSmddYRA+33f6Av07KA/Eob9SBWhn/1AbfSgW0syWd9+ZdpRE3yIBzCpQI1CnEx+
	EHWPtsBcKaSY1QCLXSNhiy5bxXFqvO68vFPvZnNPLLFGFqaWhVmSbdKxRypSrE9HLMVW
	SRTfeExLnEdE3TwgxKWAlCXgUbsGIayH44JBQTaso5RbtgTithkGR2M00lY3T+teUY4c
	Hghn8fNO52fzlj3GIyNN0liIYff2r7YH2M/0Us1+qZy7f5Y0S8w1umawGjWHrOptLwnc
	uc1nehAkGueb0ahUkVh7DqPF253ZkpCrrQgQJH1RkNQpuOX3BUt8+YpK/PXuX37fvLN6
	2Aog==
X-Gm-Message-State: ALoCoQk3iuAbQZFBI1McrQ3lvzLMwMDSfn+mUKjRKlopfT+nArjCqFUORJXB9m/QzJx/ApQP6kw/
MIME-Version: 1.0
X-Received: by 10.180.10.137 with SMTP id i9mr18666480wib.53.1411431917261;
	Mon, 22 Sep 2014 17:25:17 -0700 (PDT)
Received: by 10.194.16.38 with HTTP; Mon, 22 Sep 2014 17:25:17 -0700 (PDT)
In-Reply-To: <5420AB11.5080002@gmail.com>
References: <1411412346-4003-1-git-send-email-michael.marineau@coreos.com>
	<5420AB11.5080002@gmail.com>
Date: Mon, 22 Sep 2014 17:25:17 -0700
Message-ID: <CAGr1u3ub+HYmKuVD6udWvQw=m4QrMLTQEE5Xdj_WGuBPJAj8EA@mail.gmail.com>
Subject: Re: [RFC PATCH] Add new partition type API and convert GPT type
	checks.
From: Michael Marineau <michael.marineau@coreos.com>
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::230
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 23 Sep 2014 00:25:25 -0000

On Mon, Sep 22, 2014 at 4:04 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 22.09.2014 20:59, Michael Marineau wrote:
>> This introduces a new type() function for partmaps modeled after the
>> label() and uuid() functions for filesystems. A likely future extension
>> will be support partition labels and uuids as well. This is in
>> preparation for adding more functionality like a search.part_type
>> command.
>>
>> The msdos partition code is only partially converted for now, I'm not
>> sure about the preferred way to do this. Re-reading a msdos partition
>> table is not as easy as re-reading gpt is. One option would be to turn
>> 'msdostype' into a union or data pointer that partmap modules can stash
>> extra info in. That would also allow gpt to avoid re-reading. Being new
>> to grub, are there memory usage concerns I should be aware of here?
> Please provide a usecase. Every new feature needs a usecase. This patch
> increases core size and will not go in without a damn good usecase and
> justification why it needs to be done in core.

In reality I don't need to put anything into core, everything I need
can happily live in a brand new self-contained module. Since I need to
look up partitions by type it looked like a good opportunity to
consolidate the existing duplicated code for looking up GPT types into
a common API. If you have an alternate suggestion for cleaning up that
duplication I'm all ears, that's why I posted this early patch for
comments. :)

