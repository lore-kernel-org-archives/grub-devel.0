Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1La61n-0005pm-3D
	for mharc-grub-devel@gnu.org; Thu, 19 Feb 2009 05:21:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1La61k-0005nJ-JV
	for grub-devel@gnu.org; Thu, 19 Feb 2009 05:21:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1La61k-0005mM-0K
	for grub-devel@gnu.org; Thu, 19 Feb 2009 05:21:08 -0500
Received: from [199.232.76.173] (port=33793 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1La61j-0005m5-KF
	for grub-devel@gnu.org; Thu, 19 Feb 2009 05:21:07 -0500
Received: from mail-bw0-f160.google.com ([209.85.218.160]:58117)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1La61j-0003IY-2b
	for grub-devel@gnu.org; Thu, 19 Feb 2009 05:21:07 -0500
Received: by bwz4 with SMTP id 4so866733bwz.18
	for <grub-devel@gnu.org>; Thu, 19 Feb 2009 02:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=4H3iPhbc0IiUcKwLM/AWtS7m+7+tt8/y7c0jek6pZo4=;
	b=BhsH7x6nnIEY/kKpVE4/YUUsWgI6F6hifWLxcGTa2vM2dPjfu6SS3b2kSMHSn71aef
	aIYnioF91u4DFTtNIvVE1yrMjsJegYvj/+ujVWJ/CrBhWgies9IQBDr7iu0Fu+BWPEHT
	SGDpJr03aZt+cGXmTvycpohIADZP31S3ekxWw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=NgTJ/xryPVqthIoC6qIHwRHuFDU5mXMGJ/Yd2STCkU3Cupao3oS4/vpnMb6hDfhfhb
	YI9I7N3k/pzlHW9/FLti9p+lRQMTjbC7RX3PrsA8Q5CZLTiZ4l92aXbvPicmsIog0aUl
	9bnJ2DrNVLVt8cccLTGgNMwD5o2Xty5WX3AJc=
MIME-Version: 1.0
Received: by 10.181.149.19 with SMTP id b19mr211638bko.82.1235038864975; Thu, 
	19 Feb 2009 02:21:04 -0800 (PST)
In-Reply-To: <499C7809.6030203@student.ethz.ch>
References: <f9ca530f0902180110x3e8a0983l62947441d7129231@mail.gmail.com>
	<499C7809.6030203@student.ethz.ch>
Date: Thu, 19 Feb 2009 12:21:04 +0200
Message-ID: <f9ca530f0902190221u6bd5eb8bm4ace59f7c531249c@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: A _good_ and valid use for TPM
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
X-List-Received-Date: Thu, 19 Feb 2009 10:21:08 -0000

On Wed, Feb 18, 2009 at 11:05 PM, Jan Alsenz <janalsenz@student.ethz.ch> wrote:
> I've recently started porting TrustedGRUB (
> http://sourceforge.net/projects/trustedgrub ) to GRUB2.
> I didn't get too far as I don't have too much time right now, but I managed to
> complete the MBR bootloader.
Great! MBR is the most scary part :)

> I agree with you on the usefulness of a TPM for disk encryption and have a
> similar scheme planned.
> Regardless of the outcome of the discussion on the mailing list I would be
> interested in a "trusted" GRUB2 version. Maybe we could join forces?
Absolutely. I just hate doing work that won't appear in the mainline version :(

> BTW, the "manufacturer key" everyone is talking about is usually referred to as
> "endorsement key", which is generated during production (and whose private part
> is considered possibly in the possession of the manufacturer). I heard, that
> some newer TPM versions support reinitializing this key, but I'm not sure of
> that.
Uhm... TPM_CreateEndorsementKeyPair can be used to create the
endorsement key pair, and the spec also says that TPM chip _must_ ship
with empty endorsement key. It also can later be changed.

> And you do loose the ability to do remote attestation with "official"
> entities, if you do it.
Well, I don't care about that. And in any case, no-one uses TPM for
'official' purposes.


