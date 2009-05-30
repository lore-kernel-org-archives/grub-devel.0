Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAPqE-0003Lu-PI
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 10:47:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAPqD-0003LG-BQ
	for grub-devel@gnu.org; Sat, 30 May 2009 10:47:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAPq9-0003Jk-QG
	for grub-devel@gnu.org; Sat, 30 May 2009 10:47:21 -0400
Received: from [199.232.76.173] (port=32948 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAPq9-0003Jg-Lg
	for grub-devel@gnu.org; Sat, 30 May 2009 10:47:17 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:47246)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAPq9-0007FB-7e
	for grub-devel@gnu.org; Sat, 30 May 2009 10:47:17 -0400
Received: by mail-bw0-f161.google.com with SMTP id 5so7305928bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 07:47:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=siQSle6l7NZrul0u3Pli4bHHNwD9CHbwSNGCG/sI5Gc=;
	b=MRrS9qBYYAUrtNtH5x0eCi22QH6xY5UIBR8W3MeRpe/EUPQiHtHySWv+P0GZWqx5bm
	ai1v7BA62iCUU0+Wr6b6goC24hOGvClxQdTcm0MPmwCoe8lDF4HqKP+OA1or6iZB0+ju
	ir4zZOEC+57EEClw4aD+fsomFxDQlEwkw2zL8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=EfKTA2kBRKbV0MJlrMUIyEPBGIqCjALsESJeeMfgR46ggF42Q7yk0E6RTEyvJ72vYS
	lKYqFqlWstbc5ruTNBSrul5hdQZ8i946EiUa9NTxBMTktBrXTHhpSX7UmsrVBVLaRKnF
	9hqg0BG3zULyUldT2doCYdYWSeRY0ddGHh0bQ=
MIME-Version: 1.0
Received: by 10.204.59.14 with SMTP id j14mr3621578bkh.39.1243694835937; Sat, 
	30 May 2009 07:47:15 -0700 (PDT)
In-Reply-To: <d7ead6de0905300742u610e0ef7jc0a0e28032e81bc5@mail.gmail.com>
References: <d7ead6de0905300742u610e0ef7jc0a0e28032e81bc5@mail.gmail.com>
Date: Sat, 30 May 2009 16:47:15 +0200
Message-ID: <d7ead6de0905300747y17614952tdbafaf572987ee54@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5bf1ce7b351046b2244c2
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 3/18] start symbol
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
X-List-Received-Date: Sat, 30 May 2009 14:47:21 -0000

--001636c5bf1ce7b351046b2244c2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sat, May 30, 2009 at 4:42 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Start symbol are required in for .S which are compiled to .img to
> satisfy the linker in Apple's toolchain (perhaps in other toolchains
> too). It shouldn't increase the size of .img
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5bf1ce7b351046b2244c2
Content-Type: text/x-patch; charset=US-ASCII; name="03_start.diff"
Content-Disposition: attachment; filename="03_start.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcfsi7h0

ZGlmZiAtLWdpdCBhL2Jvb3QvaTM4Ni9wYy9ib290LlMgYi9ib290L2kzODYvcGMvYm9vdC5TCmlu
ZGV4IDljY2ZiY2EuLmZjMzFmNWEgMTAwNjQ0Ci0tLSBhL2Jvb3QvaTM4Ni9wYy9ib290LlMKKysr
IGIvYm9vdC9pMzg2L3BjL2Jvb3QuUwpAQCAtNDAsNyArNDAsOSBAQAogCSAgIGluIHJlYWwgbW9k
ZS4gKi8KIAkuY29kZTE2CiAKLS5nbG9ibCBfc3RhcnQ7IF9zdGFydDoKKy5nbG9ibCBfc3RhcnQs
IHN0YXJ0OyAKK19zdGFydDoKK3N0YXJ0OgogCS8qCiAJICogX3N0YXJ0IGlzIGxvYWRlZCBhdCAw
eDdjMDAgYW5kIGlzIGp1bXBlZCB0byB3aXRoIENTOklQIDA6MHg3YzAwCiAJICovCmRpZmYgLS1n
aXQgYS9ib290L2kzODYvcGMvcHhlYm9vdC5TIGIvYm9vdC9pMzg2L3BjL3B4ZWJvb3QuUwppbmRl
eCA0ZmRmZjc2Li5iNjJjMTQ0IDEwMDY0NAotLS0gYS9ib290L2kzODYvcGMvcHhlYm9vdC5TCisr
KyBiL2Jvb3QvaTM4Ni9wYy9weGVib290LlMKQEAgLTIzLDcgKzIzLDkgQEAKIAkuY29kZTE2CiAJ
CiAJLyogTGV0J3MgZ28gKi8KLS5nbG9ibCBfc3RhcnQ7IF9zdGFydDoKKy5nbG9ibCBzdGFydCwg
X3N0YXJ0OyAKK19zdGFydDoKK3N0YXJ0OiAKIAogICAgICAgICAvKiBSb290IGRyaXZlIHdpbGwg
ZGVmYXVsdCB0byBib290IGRyaXZlICovCiAgICAgICAgIG1vdmIJJDB4RkYsICVkaAo=
--001636c5bf1ce7b351046b2244c2--


