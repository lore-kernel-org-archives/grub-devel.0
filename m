Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOPRk-0001f2-DW
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2012 04:25:32 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42220)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOPRh-0001ev-A4
	for grub-devel@gnu.org; Sun, 29 Apr 2012 04:25:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOPRf-0007Bb-H9
	for grub-devel@gnu.org; Sun, 29 Apr 2012 04:25:28 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:46059)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SOPRf-0007BW-Ag
	for grub-devel@gnu.org; Sun, 29 Apr 2012 04:25:27 -0400
Received: by qady23 with SMTP id y23so1154060qad.0
	for <grub-devel@gnu.org>; Sun, 29 Apr 2012 01:25:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=EJZXP0z2sER2nZK4RjuzCuBGqRDD/WIVpUc71PUxOvI=;
	b=BfmwmtTz1HfH6MdRArvrdRQTMaLrcDllXVnytb3MrC4nd4yAII27FEsGz8lGLNw0Qd
	IGBYQkbErTy6GZ+Sl8hfIQEZP/UeExshuTOekW4MNh5UrISNHmoV0iSW5LVydyYuTBeJ
	WXp9y1u+mYpOlL0x1JUAMcPpAFWTvt7jKzaWnDGWR/UjGk8rcZVP77OV41zBupLf4o/0
	oiqtCbv2Y4YpRt4YZeN25jO0mktElATjRe12FKhAD0sN8eqt2hykXs+FSS4kDp8kG2ei
	CtuL/AiBwwAfEK6rIWdE5ntO8KX0wOrffatKPEodSOdH4GK+shNAP8ArnpnuBDcuZs9s
	6nDg==
MIME-Version: 1.0
Received: by 10.224.210.66 with SMTP id gj2mr14099591qab.3.1335687925727; Sun,
	29 Apr 2012 01:25:25 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Sun, 29 Apr 2012 01:25:25 -0700 (PDT)
In-Reply-To: <CAF-6-Q1+yRzFZOXjqG3bUPAzL-W0PQ5BKYusmemf7Twbw48sMg@mail.gmail.com>
References: <CAF-6-Q1+yRzFZOXjqG3bUPAzL-W0PQ5BKYusmemf7Twbw48sMg@mail.gmail.com>
Date: Sun, 29 Apr 2012 16:25:25 +0800
Message-ID: <CAF-6-Q0gEpSgTZ9zun4B_iB4iMcoxSuiSVK2ghw6tD9CJ=9fNw@mail.gmail.com>
Subject: Re: [PATCH] bug fix for efi network
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=20cf300faeab5801c304becd1492
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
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
X-List-Received-Date: Sun, 29 Apr 2012 08:25:30 -0000

--20cf300faeab5801c304becd1492
Content-Type: text/plain; charset=ISO-8859-1

Hi,

Sorry, the previous patch missed a similar bug.

On Sun, Apr 29, 2012 at 4:22 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> This patch fix a few bugs in efinet.
>
> It also change the tftp block size from 1024 to 8192, which would
> result in HUGE speed difference. In my previous testing, the larger
> the block size, the faster the speed. It can reach up to 60-70MB/s in
> 1Gb ethernet when block size is about 60K, therefore it would be a
> good idea to allow user to configure this parameter. The native tftp
> service in UEFI use a default block size of 8192.
>
> --
> Best wishes
> Bean



-- 
Best wishes
Bean

--20cf300faeab5801c304becd1492
Content-Type: text/plain; charset=US-ASCII; name="efinet.txt"
Content-Disposition: attachment; filename="efinet.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_h1lu358p1

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0LmMnCi0t
LSBncnViLWNvcmUvbmV0L2RyaXZlcnMvZWZpL2VmaW5ldC5jCTIwMTItMDMtMTAgMTk6NDE6Mjgg
KzAwMDAKKysrIGdydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0LmMJMjAxMi0wNC0yOSAw
ODoyMzo1OCArMDAwMApAQCAtNjMsMTQgKzYzLDEzIEBACiAgIGdydWJfZWZpX3VpbnRuX3QgYnVm
c2l6ZSA9IDE1MzY7CiAgIHN0cnVjdCBncnViX25ldF9idWZmICpuYjsKIAotICBuYiA9IGdydWJf
bmV0YnVmZl9hbGxvYyAoYnVmc2l6ZSk7CisgIG5iID0gZ3J1Yl9uZXRidWZmX2FsbG9jIChidWZz
aXplICsgMik7CiAgIGlmICghbmIpCiAgICAgcmV0dXJuIE5VTEw7CiAKICAgLyogUmVzZXJ2ZSAy
IGJ5dGVzIHNvIHRoYXQgMiArIDE0LzE4IGJ5dGVzIG9mIGV0aGVybmV0IGhlYWRlciBpcyBkaXZp
c2libGUKICAgICAgYnkgNC4gU28gdGhhdCBJUCBoZWFkZXIgaXMgYWxpZ25lZCBvbiA0IGJ5dGVz
LiAqLwotICBncnViX25ldGJ1ZmZfcmVzZXJ2ZSAobmIsIDIpOwotICBpZiAoIW5iKQorICBpZiAo
Z3J1Yl9uZXRidWZmX3Jlc2VydmUgKG5iLCAyKSkKICAgICB7CiAgICAgICBncnViX25ldGJ1ZmZf
ZnJlZSAobmIpOwogICAgICAgcmV0dXJuIE5VTEw7CkBAIC04NCwxNCArODMsMTMgQEAKIAogICAg
ICAgYnVmc2l6ZSA9IEFMSUdOX1VQIChidWZzaXplLCAzMik7CiAKLSAgICAgIG5iID0gZ3J1Yl9u
ZXRidWZmX2FsbG9jIChidWZzaXplKTsKKyAgICAgIG5iID0gZ3J1Yl9uZXRidWZmX2FsbG9jIChi
dWZzaXplICsgMik7CiAgICAgICBpZiAoIW5iKQogCXJldHVybiBOVUxMOwogCiAgICAgICAvKiBS
ZXNlcnZlIDIgYnl0ZXMgc28gdGhhdCAyICsgMTQvMTggYnl0ZXMgb2YgZXRoZXJuZXQgaGVhZGVy
IGlzIGRpdmlzaWJsZQogCSBieSA0LiBTbyB0aGF0IElQIGhlYWRlciBpcyBhbGlnbmVkIG9uIDQg
Ynl0ZXMuICovCi0gICAgICBncnViX25ldGJ1ZmZfcmVzZXJ2ZSAobmIsIDIpOwotICAgICAgaWYg
KCFuYikKKyAgICAgIGlmIChncnViX25ldGJ1ZmZfcmVzZXJ2ZSAobmIsIDIpKQogCXsKIAkgIGdy
dWJfbmV0YnVmZl9mcmVlIChuYik7CiAJICByZXR1cm4gTlVMTDsKCj09PSBtb2RpZmllZCBmaWxl
ICdncnViLWNvcmUvbmV0L3RmdHAuYycKLS0tIGdydWItY29yZS9uZXQvdGZ0cC5jCTIwMTItMDIt
MTIgMTg6MTE6MDYgKzAwMDAKKysrIGdydWItY29yZS9uZXQvdGZ0cC5jCTIwMTItMDQtMjkgMDg6
MTA6MjkgKzAwMDAKQEAgLTMyMCw5ICszMjAsOSBAQAogICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4g
KCJibGtzaXplIikgKyAxOwogICBycnEgKz0gZ3J1Yl9zdHJsZW4gKCJibGtzaXplIikgKyAxOwog
Ci0gIGdydWJfc3RyY3B5IChycnEsICIxMDI0Iik7Ci0gIHJycWxlbiArPSBncnViX3N0cmxlbiAo
IjEwMjQiKSArIDE7Ci0gIHJycSArPSBncnViX3N0cmxlbiAoIjEwMjQiKSArIDE7CisgIGdydWJf
c3RyY3B5IChycnEsICI4MTkyIik7CisgIHJycWxlbiArPSBncnViX3N0cmxlbiAoIjgxOTIiKSAr
IDE7CisgIHJycSArPSBncnViX3N0cmxlbiAoIjgxOTIiKSArIDE7CiAKICAgZ3J1Yl9zdHJjcHkg
KHJycSwgInRzaXplIik7CiAgIHJycWxlbiArPSBncnViX3N0cmxlbiAoInRzaXplIikgKyAxOwoK
--20cf300faeab5801c304becd1492--

