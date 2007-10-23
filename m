Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IkF9n-0006tk-58
	for mharc-grub-devel@gnu.org; Tue, 23 Oct 2007 04:30:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IkF9k-0006qN-EE
	for grub-devel@gnu.org; Tue, 23 Oct 2007 04:30:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IkF9i-0006my-Pu
	for grub-devel@gnu.org; Tue, 23 Oct 2007 04:30:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IkF9i-0006k7-Li
	for grub-devel@gnu.org; Tue, 23 Oct 2007 04:30:30 -0400
Received: from wx-out-0506.google.com ([66.249.82.238])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1IkF9e-0008VG-Iv
	for grub-devel@gnu.org; Tue, 23 Oct 2007 04:30:26 -0400
Received: by wx-out-0506.google.com with SMTP id s7so1446733wxc
	for <grub-devel@gnu.org>; Tue, 23 Oct 2007 01:30:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=+eX5cBR8g2MULYg5rhyw6WXejFv0qYqzsS2jLgptO40=;
	b=iJRWjdC8EEihzE27Ua5cmyMKVBN3za5U2eF3QMfSf/iR/Pj5qQ02xQyDdCR0VhOAc5Omg8Fa6l9XQBJDG/mXMNGTyMDd+UaLqaarrLLsuTeNNhv5s6sHHtUAtpSv+kns5xwmb7qAW7e6mOBn3KxjeWFV++XTXwTQNjScenC8xmo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=TVvJeiSvMEdwepqjKkVsNmW7d7wPQst1mKiSwyzvfTk0VYZjt8PGUW4vhIgWJz7+NeKOtqARTzQ4T8y9idh0S3iy+loWUFSqOzPCPmUmlBWlg7v+2WMIrFVoM7VW6uDr1brRP95ECEc4DaZha7Mnpg5B3PrtelYfmhTmUsSWVHU=
Received: by 10.90.93.6 with SMTP id q6mr363892agb.1193128225525;
	Tue, 23 Oct 2007 01:30:25 -0700 (PDT)
Received: by 10.90.27.9 with HTTP; Tue, 23 Oct 2007 01:30:25 -0700 (PDT)
Message-ID: <8a2a06bb0710230130x50a2bad6uf6694c2c150dc6d6@mail.gmail.com>
Date: Tue, 23 Oct 2007 10:30:25 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071023052903.GA19186@thorin>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_31575_18490706.1193128225515"
References: <8a2a06bb0710100815g5facd8eeyf836034b8b450447@mail.gmail.com>
	<20071010192711.GB26777@thorin>
	<8a2a06bb0710101435vc0da37o3600611bf223906c@mail.gmail.com>
	<20071022200919.GA11800@thorin>
	<8a2a06bb0710221433r4b023fd6ud79226770c8234b7@mail.gmail.com>
	<20071023052903.GA19186@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Workaround for grub_ofdisk_read()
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
X-List-Received-Date: Tue, 23 Oct 2007 08:30:32 -0000

------=_Part_31575_18490706.1193128225515
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hell[o]

> You sent a patch, but the patch didn't fix the problem.  The code we have is
> obviously buggy, but we don't know exactly what should it do.

Eeeek, why ? No one told me that there is any problem in it. Maybe you
talk about first one ? Attached current.

-- 
--- Marcin 'Morgoth' Kurek ---

------=_Part_31575_18490706.1193128225515
Content-Type: text/x-patch; name=grub2-ieee1275-fix-read.patch
Content-Transfer-Encoding: base64
X-Attachment-Id: f_f845p955
Content-Disposition: attachment; filename=grub2-ieee1275-fix-read.patch

ZGlmZiAtdXJOIGdydWIyLm9yZy9kaXNrL2llZWUxMjc1L29mZGlzay5jIGdydWIyL2Rpc2svaWVl
ZTEyNzUvb2ZkaXNrLmMKLS0tIGdydWIyLm9yZy9kaXNrL2llZWUxMjc1L29mZGlzay5jCTIwMDct
MDctMjIgMDE6MzI6MjAuMDAwMDAwMDAwICswMjAwCisrKyBncnViMi9kaXNrL2llZWUxMjc1L29m
ZGlzay5jCTIwMDctMTAtMTUgMjE6NDU6NDAuOTk4MjEwMzU4ICswMjAwCkBAIC0xMjQsNyArMTI0
LDcgQEAKIGdydWJfb2ZkaXNrX3JlYWQgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19hZGRy
X3Qgc2VjdG9yLAogCQkgIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmJ1ZikKIHsKLSAgZ3J1Yl9z
c2l6ZV90IHN0YXR1cywgYWN0dWFsOworICBncnViX3NzaXplX3Qgc3RhdHVzID0gMCwgYWN0dWFs
ID0gMDsKICAgdW5zaWduZWQgbG9uZyBsb25nIHBvczsKIAogICBncnViX2RwcmludGYgKCJkaXNr
IiwKQEAgLTEzOSw5ICsxMzksMTAgQEAKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
UkVBRF9FUlJPUiwKIAkJICAgICAgICJTZWVrIGVycm9yLCBjYW4ndCBzZWVrIGJsb2NrICVsbHUi
LAogCQkgICAgICAgc2VjdG9yKTsKKyAgc2l6ZSAqPSA1MTJVTDsKICAgZ3J1Yl9pZWVlMTI3NV9y
ZWFkICgoZ3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QpIGRpc2stPmRhdGEsIGJ1ZiwKLQkJICAgICAg
c2l6ZSAqIDUxMlVMLCAmYWN0dWFsKTsKLSAgaWYgKGFjdHVhbCAhPSBhY3R1YWwpCisJCSAgICAg
IHNpemUsICZhY3R1YWwpOworICBpZiAoYWN0dWFsICE9IHNpemUpCiAgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX1JFQURfRVJST1IsICJSZWFkIGVycm9yIG9uIGJsb2NrOiAlbGx1IiwK
IAkJICAgICAgIHNlY3Rvcik7CiAgICAgCg==
------=_Part_31575_18490706.1193128225515--


