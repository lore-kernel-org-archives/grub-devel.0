Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zvl78-00066e-3E
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 06:59:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1Zvl75-00066J-IX
	for grub-devel@gnu.org; Mon, 09 Nov 2015 06:59:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1Zvl74-0007DL-Ot
	for grub-devel@gnu.org; Mon, 09 Nov 2015 06:59:55 -0500
Received: from mail-ob0-x234.google.com ([2607:f8b0:4003:c01::234]:33893)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@gmail.com>) id 1Zvl74-0007DF-KV
	for grub-devel@gnu.org; Mon, 09 Nov 2015 06:59:54 -0500
Received: by obbza9 with SMTP id za9so138358015obb.1
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 03:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=ASfiEAxVILeFwc62bEePw+8AUSOroCfO1GoVENRsdsw=;
	b=qayhqAWfkkvpRocb6fdEBVd9N3g0dL+uU1+4qcp/N/Jib0L/0Hr+IAOBCyXZQv8MSS
	3nObxJckpzghnggpKkM9eegv0d44vQfONniKdUddnGk08kF/r0drKpa8V3LFsR+c848E
	4bjGzmMIyNPykEd2kbLSAqAEUT+04kUiLDdakY6c/oRRU2cRh89XZoi2CPsl7ufPTYUv
	5kA0MMCXmaXrqm8p+MPRMZsF33MohRrP0/+yFyTrFtZ5oylbrhqex2B+nHNWSiQt69ff
	KuQhPnPW8UE6ugbVxnmdkZYam3gpM8gRZrpArjEYloCxo9PGFyP1FuNSskkUdMUaIP4W
	u6yA==
X-Received: by 10.60.44.228 with SMTP id h4mr15524580oem.64.1447070394099;
	Mon, 09 Nov 2015 03:59:54 -0800 (PST)
MIME-Version: 1.0
Received: by 10.202.55.65 with HTTP; Mon, 9 Nov 2015 03:59:34 -0800 (PST)
In-Reply-To: <56407989.50903@gmail.com>
References: <1447032789-17670-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
	<56407989.50903@gmail.com>
From: Paulo Flabiano Smorigo <pfsmorigo@gmail.com>
Date: Mon, 9 Nov 2015 09:59:34 -0200
Message-ID: <CABaM_XtSc99NDU=nyxGXgvO5Ff5rCdm5_oPMOhvK5afh+ohSQA@mail.gmail.com>
Subject: Re: [PATCH] ofdisk: allocate space for vscsi table
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::234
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
X-List-Received-Date: Mon, 09 Nov 2015 11:59:56 -0000

On Mon, Nov 9, 2015 at 8:46 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 09.11.2015 02:33, Paulo Flabiano Smorigo wrote:
>> +      /* 64 entries should be enough */
>> +      table_size =3D sizeof (grub_uint64_t) * 64;
> Can we do something better than assuming a particular upper limit? You
> don't even pass this limit to the function in any way. You basically get
> a buffer overflow. Should we perhaps pass the limit in nentries? Or do
> something similar?

For sas there is an input attribute called max that I use as an upper
limit. AFAIK, vscsi method doesn't have it. nentries is a output
attribute.

I'll investigate it.

>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

