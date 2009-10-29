Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3chM-000140-CW
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2009 17:38:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3chK-00013v-NN
	for grub-devel@gnu.org; Thu, 29 Oct 2009 17:38:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3chF-00012l-A6
	for grub-devel@gnu.org; Thu, 29 Oct 2009 17:38:21 -0400
Received: from [199.232.76.173] (port=49273 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3chF-00012i-4I
	for grub-devel@gnu.org; Thu, 29 Oct 2009 17:38:17 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:49621)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N3chE-0000r8-K2
	for grub-devel@gnu.org; Thu, 29 Oct 2009 17:38:16 -0400
Received: by pwj10 with SMTP id 10so311841pwj.26
	for <grub-devel@gnu.org>; Thu, 29 Oct 2009 14:38:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=GBWGLA8oKaQMwOy21j6jxZmXXOHAUOu5ENf6vne8aWo=;
	b=KZzVi67A0CfX3Zv0nCF6HMAwOd2gTOH5S2WiAlH/1tHYX+ulfmLRYBb5GQB5ljydY0
	11WlaDpKswytxka1fVCeu2oZuq2Zy9qQmmExcSO7JT6dunKAjpPxTQnHabcLdqtTtroq
	0PlSOg4IbEvdVXsiF5f+Fcs30NiBam0YQLcp4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=D69R6KOAIIegaj+jg3qwjXYjhydRjIWQ5+HyNItU6B7ipSZJn3Yzbdetn+iKvrbGjc
	FE9lHc8TIh4t8kQNsBeS42Y7YfnPbsXwRVZb5n/tI3oGJFUO/05TFuwXTwuSypzWxcoF
	jAC288ufaQKmmDzrwIJOd/0Q91bF9WoYQ2FKk=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.140.143.11 with SMTP id q11mr30716rvd.180.1256852295783; Thu, 
	29 Oct 2009 14:38:15 -0700 (PDT)
In-Reply-To: <9dd6c8710910291426u5d8923d6gc3eb21ae0ab7ffa7@mail.gmail.com>
References: <9dd6c8710910291426u5d8923d6gc3eb21ae0ab7ffa7@mail.gmail.com>
Date: Thu, 29 Oct 2009 17:38:15 -0400
X-Google-Sender-Auth: 9315930f711b7f56
Message-ID: <57a6d2110910291438m1652a6b1idb89dd9b628a55b5@mail.gmail.com>
From: Andrew Clausen <clausen@econ.upenn.edu>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=000e0cd21708a0157d047719baf1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Fwd: Your grub patch doesn't apply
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
X-List-Received-Date: Thu, 29 Oct 2009 21:38:22 -0000

--000e0cd21708a0157d047719baf1
Content-Type: text/plain; charset=UTF-8

Hi all,

My patch for the bug
https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/463015 apparently
had some tabbing problems.  Jordan Ugga kindly fixed the patch up.

Cheers,
Andrew


---------- Forwarded message ----------
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: 2009/10/29
Subject: Your grub patch doesn't apply
To: clausen@econ.upenn.edu


When I tried to apply your patch to Ubuntu's grub 1.97 beta4 source it
did not apply, your indentation is wrong.

I don't know if it's that your mail client mangled the indentation or
you just were screwed up by the fact that they use tabs and spaces for
indentation ( ugh ) but you should fix your patch, make sure your
email ( the whole thing ) can be successfully applied as a patch and
resend it. Also, you might want to rename dummy_func since your patch
makes it actually do something. I've attached the patch that ended up
on the mailing list and the launchpad bug report, and a working patch.

Sorry if you already knew all of that and it was just an oversight /
MUA bug / error on my end.

Jordan Uggla ( Jordan_U on irc.freenode.net )

--000e0cd21708a0157d047719baf1
Content-Type: application/octet-stream; name=your_patch
Content-Disposition: attachment; filename=your_patch
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g1e0py1i0

LS0tIGdydWItMS45N35iZXRhNC9rZXJuL2ZzLmMgMjAwOS0wNy0xNiAxODoxNDowOS4wMDAwMDAw
MDAgLTA0MDAKKysrIGdydWItMS45N35iZXRhNC1maXhlZC9rZXJuL2ZzLmMgMjAwOS0xMC0yOCAy
MjozNjo0OS4wMDAwMDAwMDAgLTA0MDAKQEAgLTY1LDEyICs2NSwxNCBAQAogZ3J1Yl9mc19wcm9i
ZSAoZ3J1Yl9kZXZpY2VfdCBkZXZpY2UpCiB7CiAgIGdydWJfZnNfdCBwOworIGludCBmb3VuZF9m
aWxlOwogICBhdXRvIGludCBkdW1teV9mdW5jIChjb25zdCBjaGFyICpmaWxlbmFtZSwKICAgICAg
ICAgIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbyk7CgogICBpbnQgZHVtbXlf
ZnVuYyAoY29uc3QgY2hhciAqZmlsZW5hbWUgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICAg
IGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbyBfX2F0dHJpYnV0ZV9fICgodW51
c2VkKSkpCiAgICAgeworIGZvdW5kX2ZpbGUgPSAxOwogICAgICAgcmV0dXJuIDE7CiAgICAgfQoK
QEAgLTgyLDggKzg0LDEwIEBACiAgICAgICBmb3IgKHAgPSBncnViX2ZzX2xpc3Q7IHA7IHAgPSBw
LT5uZXh0KQogIHsKICAgIGdydWJfZHByaW50ZiAoImZzIiwgIkRldGVjdGluZyAlcy4uLlxuIiwg
cC0+bmFtZSk7CisKKyBmb3VuZF9maWxlID0gMDsKICAgIChwLT5kaXIpIChkZXZpY2UsICIvIiwg
ZHVtbXlfZnVuYyk7Ci0gaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfTk9ORSkKKyBpZiAoZ3J1
Yl9lcnJubyA9PSBHUlVCX0VSUl9OT05FICYmIGZvdW5kX2ZpbGUpCiAgICAgIHJldHVybiBwOwoK
ICAgIGdydWJfZXJyb3JfcHVzaCAoKTsK
--000e0cd21708a0157d047719baf1
Content-Type: application/octet-stream; name=working_patch
Content-Disposition: attachment; filename=working_patch
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g1e0qk7u1

ZGlmZiAtLWdpdCBhL2tlcm4vZnMuYyBiL2tlcm4vZnMuYwppbmRleCAwYzQ1NjM3Li4wMTU0ZGI0
IDEwMDY0NAotLS0gYS9rZXJuL2ZzLmMKKysrIGIva2Vybi9mcy5jCkBAIC02NSwxMiArNjUsMTQg
QEAgZ3J1Yl9mc190CiBncnViX2ZzX3Byb2JlIChncnViX2RldmljZV90IGRldmljZSkKIHsKICAg
Z3J1Yl9mc190IHA7CisgIGludCBmb3VuZF9maWxlOwogICBhdXRvIGludCBkdW1teV9mdW5jIChj
b25zdCBjaGFyICpmaWxlbmFtZSwKIAkJICAgICAgIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tf
aW5mbyAqaW5mbyk7CiAKICAgaW50IGR1bW15X2Z1bmMgKGNvbnN0IGNoYXIgKmZpbGVuYW1lIF9f
YXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAkJICBjb25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2lu
Zm8gKmluZm8gIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSkKICAgICB7CisgICAgICBmb3VuZF9m
aWxlID0gMTsKICAgICAgIHJldHVybiAxOwogICAgIH0KIApAQCAtODIsOCArODQsMTAgQEAgZ3J1
Yl9mc19wcm9iZSAoZ3J1Yl9kZXZpY2VfdCBkZXZpY2UpCiAgICAgICBmb3IgKHAgPSBncnViX2Zz
X2xpc3Q7IHA7IHAgPSBwLT5uZXh0KQogCXsKIAkgIGdydWJfZHByaW50ZiAoImZzIiwgIkRldGVj
dGluZyAlcy4uLlxuIiwgcC0+bmFtZSk7CisKKwkgIGZvdW5kX2ZpbGUgPSAwOwogCSAgKHAtPmRp
cikgKGRldmljZSwgIi8iLCBkdW1teV9mdW5jKTsKLQkgIGlmIChncnViX2Vycm5vID09IEdSVUJf
RVJSX05PTkUpCisJICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9OT05FICYmIGZpbGVfZm91
bmQpKQogCSAgICByZXR1cm4gcDsKIAogCSAgZ3J1Yl9lcnJvcl9wdXNoICgpOwo=
--000e0cd21708a0157d047719baf1--


