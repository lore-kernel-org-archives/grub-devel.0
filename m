Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBFQW-00026L-KR
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 17:52:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBFQS-00022A-Hy
	for grub-devel@gnu.org; Mon, 01 Jun 2009 17:52:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBFQN-0001uS-Qr
	for grub-devel@gnu.org; Mon, 01 Jun 2009 17:52:11 -0400
Received: from [199.232.76.173] (port=42356 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBFQN-0001uD-JQ
	for grub-devel@gnu.org; Mon, 01 Jun 2009 17:52:07 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:54017)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MBFQN-00055Y-7g
	for grub-devel@gnu.org; Mon, 01 Jun 2009 17:52:07 -0400
Received: by bwz5 with SMTP id 5so8608705bwz.42
	for <grub-devel@gnu.org>; Mon, 01 Jun 2009 14:52:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=gMq8WTkjW0EeHPPujq9zAtjEeMuxbSjQRzrpNZTCtGA=;
	b=yH6iGFl3L0Pshjwitz7I400RJBw7byIZH35GaRFtwHStJ5+qKbXwlWJkH2Lg1/72pe
	3UzUPv7xWb7EFTzrBkhEbwg//MpxTCGTBnozYo8yIScM8BdafRrs7HUghR2RQ9Wejsyd
	ScTGKuMafkMReMq1QZW4au12PWPN6sOshhtxU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=vco75cIO7z+bm2XZpSVv2dWCCpRF4AHEYYzWpzdjWlwBWHHVt35TPxIPdbfu29Vp3s
	dVJbI9MwaCfflydBFb90z7sV8kFEAwKB9DnJEUVQyUHotbtmgLFEKpUwwEGgZ23txg61
	hb05kl8vXihpadbZL+T29g7MImov5xsHrARzo=
MIME-Version: 1.0
Received: by 10.204.62.135 with SMTP id x7mr6058657bkh.124.1243893126222; Mon, 
	01 Jun 2009 14:52:06 -0700 (PDT)
Date: Mon, 1 Jun 2009 23:52:06 +0200
Message-ID: <d7ead6de0906011452l26f1538u8a107f50ffc448ec@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c59909ed5256046b506f72
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Support BSD loading from unnested partition (e.g. on GPT)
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
X-List-Received-Date: Mon, 01 Jun 2009 21:52:13 -0000

--001636c59909ed5256046b506f72
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. Currently if BSD partition is unnested grub2 passes to bsd as
if it was booting from 'a' partition. Here is a fix

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c59909ed5256046b506f72
Content-Type: text/x-diff; charset=US-ASCII; name="bsdp.diff"
Content-Disposition: attachment; filename="bsdp.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvfpuh9g0

ZGlmZiAtLWdpdCBhL2xvYWRlci9pMzg2L2JzZC5jIGIvbG9hZGVyL2kzODYvYnNkLmMKaW5kZXgg
YWIzYTYzNS4uYjMyOTkyNyAxMDA2NDQKLS0tIGEvbG9hZGVyL2kzODYvYnNkLmMKKysrIGIvbG9h
ZGVyL2kzODYvYnNkLmMKQEAgLTgyLDcgKzgyLDkgQEAgZ3J1Yl9ic2RfZ2V0X2RldmljZSAoZ3J1
Yl91aW50MzJfdCAqIGJpb3NkZXYsCiB7CiAgIGNoYXIgKnA7CiAKLSAgKmJpb3NkZXYgPSAqdW5p
dCA9ICpzbGljZSA9ICpwYXJ0ID0gMDsKKyAgKmJpb3NkZXYgPSAqdW5pdCA9IDA7CisgICpzbGlj
ZSA9IDB4ZmU7CisgICpwYXJ0ID0gMHhmZjsKICAgcCA9IGdydWJfZW52X2dldCAoInJvb3QiKTsK
ICAgaWYgKChwKSAmJiAoKHBbMF0gPT0gJ2gnKSB8fCAocFswXSA9PSAnZicpKSAmJiAocFsxXSA9
PSAnZCcpICYmCiAgICAgICAocFsyXSA+PSAnMCcpICYmIChwWzJdIDw9ICc5JykpCg==
--001636c59909ed5256046b506f72--


