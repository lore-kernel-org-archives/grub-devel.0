Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhX84-0000kH-VL
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 18:46:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhX82-0000fB-4d
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:46:54 -0500
Received: from [140.186.70.92] (port=55418 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhX81-0000e9-8Z
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:46:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NhX80-0005B0-Pq
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:46:53 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:57583)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NhX80-0005Aw-IL
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:46:52 -0500
Received: by fxm7 with SMTP id 7so7006564fxm.8
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 15:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type; bh=q+zfwNy/aIR56cw53zoH2eOr6RNGMUUThsqG37rzpNA=;
	b=jYJ6xFT3A1K0j3UD2hotsdUUgG6sVlqaploO1xKVbPGBI5EMHxscP7CcTZAk+Nodwc
	UGnfDrpFHZHyOjfR1NsMO8NomWcMWQ7RLd8J/OM2HNIvezeuJrfKii9GdmjfA8JYF1ao
	Lw0qw72YtH0ZT2+d0/GE7yBvY/03KOyvRJM/I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type;
	b=MvRAf7J7oh5ctFoX43eHOwLGODz2CJfDcdeBHmDXJvOAse+3jq+jcNAB/r36O1fv4f
	OlcT5Ew8/K9v3dtAI+H1QnVSwYk1M9+KxeVyE8bUgDlM/HvD6nRZUaCt+LS/w54iZjy9
	NVyzTwB1zLcRaJi5YXYwXqqjEezp6jZTx3tw4=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.184.72 with SMTP id x8mr701388hbg.44.1266364011422; Tue, 
	16 Feb 2010 15:46:51 -0800 (PST)
In-Reply-To: <a5d587fb1002161525lfc54576wff83e58614028ed5@mail.gmail.com>
References: <a5d587fb1002140426s4a33a70fn936686689608a5f6@mail.gmail.com> 
	<a5d587fb1002161525lfc54576wff83e58614028ed5@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Wed, 17 Feb 2010 00:46:31 +0100
X-Google-Sender-Auth: c24dd597455e0287
Message-ID: <a5d587fb1002161546x51d54ebeg5dfe82c6a49672c8@mail.gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016364d26a30ea3a8047fc059e9
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [patch] scrolling bug
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Feb 2010 23:46:55 -0000

--0016364d26a30ea3a8047fc059e9
Content-Type: text/plain; charset=UTF-8

Apparently it is the case.

Please test/apply.

Thanks

Michal

--0016364d26a30ea3a8047fc059e9
Content-Type: text/x-diff; charset=US-ASCII; name="scrollfix.patch"
Content-Disposition: attachment; filename="scrollfix.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g5rce5rw1

PT09IG1vZGlmaWVkIGZpbGUgJ3ZpZGVvL2ZiL3ZpZGVvX2ZiLmMnCi0tLSB2aWRlby9mYi92aWRl
b19mYi5jCTIwMTAtMDItMDMgMDA6MjQ6MDcgKzAwMDAKKysrIHZpZGVvL2ZiL3ZpZGVvX2ZiLmMJ
MjAxMC0wMi0xNiAyMzo0NDowOSArMDAwMApAQCAtOTg1LDYgKzk4NSwxMyBAQCBncnViX3ZpZGVv
X2ZiX3Njcm9sbCAoZ3J1Yl92aWRlb19jb2xvcl90CiAgICAgICBsaW5lZGVsdGEgPSB0YXJnZXQu
bW9kZV9pbmZvLT5waXRjaAogCS0gd2lkdGggKiB0YXJnZXQubW9kZV9pbmZvLT5ieXRlc19wZXJf
cGl4ZWw7CiAgICAgICBsaW5lbGVuID0gd2lkdGggKiB0YXJnZXQubW9kZV9pbmZvLT5ieXRlc19w
ZXJfcGl4ZWw7CisgICAgICBpZiAoZHkgPiAwIHx8IChkeSA9PSAwICYmIGR4ID4gMCkpCisgICAg
ICAgIHsKKyAgICAgICAgICBzcmNfeCArPSB3aWR0aCAtIDE7CisgICAgICAgICAgZHN0X3ggKz0g
d2lkdGggLSAxOworICAgICAgICAgIHNyY195ICs9IGhlaWdodCAtIDE7CisgICAgICAgICAgZHN0
X3kgKz0gaGVpZ2h0IC0gMTsKKyAgICAgICAgfQogI2RlZmluZSBET19TQ1JPTEwgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAogICAgICAgLyogQ2hl
Y2sgdmVydGljYWwgZGlyZWN0aW9uIG9mIHRoZSBtb3ZlLiAgKi8gICAgICAgICAgICAgICAgICAg
XAogICAgICAgaWYgKGR5IDwgMCB8fCAoZHkgPT0gMCAmJiBkeCA8IDApKSAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgXApAQCAtMTAwNiwxMSArMTAxMyw5IEBAIGdydWJfdmlkZW9fZmJfc2Ny
b2xsIChncnViX3ZpZGVvX2NvbG9yX3QKIAl7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAogCSAgLyogM2IuIE1vdmUgZGF0YSBkb3du
d2FyZHMuICAqLyAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCiAJICBkc3QgPSAodm9pZCAq
KSBncnViX3ZpZGVvX2ZiX2dldF92aWRlb19wdHIgKCZ0YXJnZXQsCSAgICAgXAotCQkJCQkgICAg
IGRzdF94ICsgd2lkdGggLSAxLCAgICAgIFwKLQkJCQkJICAgICBkc3RfeSArIGhlaWdodCAtIDEp
OyAgICBcCisJCQkJCQkgICAgICBkc3RfeCwgZHN0X3kpOyBcCiAJICBzcmMgPSAodm9pZCAqKSBn
cnViX3ZpZGVvX2ZiX2dldF92aWRlb19wdHIgKCZ0YXJnZXQsCSAgICAgXAotCQkJCQkgICAgIHNy
Y194ICsgd2lkdGggLSAxLCAgICAgIFwKLQkJCQkJICAgICBzcmNfeSArIGhlaWdodCAtIDEpOyAg
ICBcCisJCQkJCQkgICAgICBzcmNfeCwgc3JjX3kpOyBcCiAJICBmb3IgKGogPSAwOyBqIDwgaGVp
Z2h0OyBqKyspICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKIAkgICAgeyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAogCSAgICAg
IGZvciAoaSA9IDA7IGkgPCBsaW5lbGVuOyBpKyspICAgICAgICAgICAgICAgICAgICAgICAgICBc
Cgo=
--0016364d26a30ea3a8047fc059e9--


