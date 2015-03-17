Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YXvZW-000408-DY
	for mharc-grub-devel@gnu.org; Tue, 17 Mar 2015 13:46:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38323)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1YXvZU-0003xd-3w
	for grub-devel@gnu.org; Tue, 17 Mar 2015 13:46:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1YXvZS-0007UW-UJ
	for grub-devel@gnu.org; Tue, 17 Mar 2015 13:46:28 -0400
Received: from mail-oi0-x229.google.com ([2607:f8b0:4003:c06::229]:33833)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mattroisang@gmail.com>) id 1YXvZS-0007UO-NA
	for grub-devel@gnu.org; Tue, 17 Mar 2015 13:46:26 -0400
Received: by oier21 with SMTP id r21so15157072oie.1
	for <grub-devel@gnu.org>; Tue, 17 Mar 2015 10:46:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=79Ds/9EkFDzb0e+Mtzu1X10iF1z0CDx7xD+vvPrKT0M=;
	b=vWbw/9mnfl1hbuxMS8MJ3xkBhKL0x003BNvfRZMmm8Yi/3RixK5qv1mrQ7i9lC1Nri
	kvPM4uyWoQWNDJivgG5phybnObr2gFyVND9qDqidYZdEqV3AvHRzHubmTF9oCJqYx4jk
	xGBSILiEk6q7cRu38H2ALgw+pIF2ccFYTbKNSwXCNIFUKvkFKsGVyfIuxiYR+sNgPALx
	O/+rsLiZAijxrmTqFYmaUl6b50+YjGaBQNckPaFHLfDqGNqJGE1UZMIDYUDvcK7ZnqT8
	96Q4jhHsxfFAAu63LgHrvQTNUBxlF8MaS1Wdle2h1DQuzqsaAcvKDo3kCKmBtdeRA05e
	vn6Q==
MIME-Version: 1.0
X-Received: by 10.202.59.131 with SMTP id i125mr50860545oia.125.1426614385713; 
	Tue, 17 Mar 2015 10:46:25 -0700 (PDT)
Received: by 10.182.153.98 with HTTP; Tue, 17 Mar 2015 10:46:25 -0700 (PDT)
In-Reply-To: <CAA0a8nWjasv6VNZhbVTmz4-hjTuaUX0mzSnqi9q-KRGNWZyuww@mail.gmail.com>
References: <CAA0a8nWjasv6VNZhbVTmz4-hjTuaUX0mzSnqi9q-KRGNWZyuww@mail.gmail.com>
Date: Tue, 17 Mar 2015 10:46:25 -0700
Message-ID: <CAA0a8nV+RtLet73SzhOhmCH1m8-V+zwZOEuNfBue_YrCBtL-gQ@mail.gmail.com>
Subject: Re: GnuTLS Self-Test Question
From: Mat Troi <mattroisang@gmail.com>
To: GnuTLS mailing list <gnutls-help@lists.gnutls.org>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113cc356b12aa905117f8b13
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::229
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
X-List-Received-Date: Tue, 17 Mar 2015 17:46:29 -0000

--001a113cc356b12aa905117f8b13
Content-Type: text/plain; charset=UTF-8

Hi just an update on this question, it appears these 6 tests that failed in
version 2.8.6 passed in version 3.3.9.  I compared the test codes and they
looked identical (the different is in nits like printf etc...).   Just
wondering if other people see the same results as me when running 2.8.6,
thanks.

On Fri, Feb 20, 2015 at 12:56 PM, Mat Troi <mattroisang@gmail.com> wrote:

> Hi,
>
> I am trying to run GnuTLS and I have 6 errors:
> Hostname correctly matches (1)
> Hostname correctly matches (1)
> Hostname correctly matches (1)
> Hostname correctly does not match (0)
> Self test `./hostname-check' finished with 1 errors
> FAIL: hostname-check
> ....
> ....
>         Adding CA certificate...done
>         CA Certificate: subject
> `O=#130b43416365727420496e632e,OU=#1315687474703a2f2f7777772e4341636572742e6f7267,CN=#131343416365727420436c617373203320526f6f74',
> issuer
> `O=#1307526f6f74204341,OU=#1315687474703a2f2f7777772e6361636572742e6f7267,CN=#131943412043657274205369676e696e6720417574686f72697479,EMAIL=#1612737570706f7274406361636572742e6f7267',
> RSA key 4096 bits, signed using RSA-MD5 (broken!), activated `2005-10-14
> 07:36:55 UTC', expires `2033-03-28 07:36:55 UTC', SHA-1 fingerprint
> `db4c4269073fe9c2a37d890a5c1b18c4184e2a2d'
>         Verifying...(null): verify_status: 1026 expected: 0
>         Cleanup...done
> Exit status..
> FAIL: chainverify
> ....
> ....
> crq_key_id |<2>| ASSERT:
> /builds/adlai/userland-gnutls/components/gnutls/gnutls-2.8.6/lib/x509/crq.c:2343
> Key[RSA] generation ok: 0
> Key ids are identical. OK.
> Key[DSA] generation ok: 0
> Key ids are identical. OK.
> Self test `./crq_key_id' finished with 4 errors
> FAIL: crq_key_id
> gnutls_x509_privkey_sign_hash
> gnutls_x509_crt_get_verify_algorithm
> loop 0
> loop 1
> Self test `./x509sign-verify' finished with 2 errors
> FAIL: x509sign-verify
> ...
> ...
> client: Handshake failed
> GNUTLS ERROR: A TLS packet with unexpected length was received.
> server: ready. Listening to port '5556'.
> Self test `./x509self' finished with 1 errors
> server: ready. Listening to port '5556'.
> Launched, generating DH parameters...
> server: connection from 127.0.0.1, port 37430
> Self test `./x509self' finished with 1 errors
> FAIL: x509self
> ....
> ....
> client: Handshake failed
> GNUTLS ERROR: A TLS packet with unexpected length was received.
> server: ready. Listening to port '5556'.
> Self test `./x509dn' finished with 1 errors
> server: client failed with exit status 1
> server: ready. Listening to port '5556'.
> Launched, generating DH parameters...
> server: connection from 127.0.0.1, port 46399
> Self test `./x509dn' finished with 2 errors
> FAIL: x509dn
>
> This is for running self test 2.8.6 gnuTLS.  Has anyone seen this problem
> or know how to solve?
>
> Thanks,
> Mat Troi
>

--001a113cc356b12aa905117f8b13
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi just an update on this question, it appears these 6 tes=
ts that failed in version 2.8.6 passed in version 3.3.9.=C2=A0 I compared t=
he test codes and they looked identical (the different is in nits like prin=
tf etc...).=C2=A0=C2=A0 Just wondering if other people see the same results=
 as me when running 2.8.6, thanks.<br></div><div class=3D"gmail_extra"><br>=
<div class=3D"gmail_quote">On Fri, Feb 20, 2015 at 12:56 PM, Mat Troi <span=
 dir=3D"ltr">&lt;<a href=3D"mailto:mattroisang@gmail.com" target=3D"_blank"=
>mattroisang@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex"><div dir=3D"ltr"><div><div><div><div>Hi,<br><br></div>I am trying to ru=
n GnuTLS and I have 6 errors:<br>Hostname correctly matches (1)<br>Hostname=
 correctly matches (1)<br>Hostname correctly matches (1)<br>Hostname correc=
tly does not match (0)<br>Self test `./hostname-check&#39; finished with 1 =
errors<br>FAIL: hostname-check<br>....<br>....<br>=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 Adding CA certificate...done<br>=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 CA Certificate: subject `O=3D#130b43416365727420496e632e=
,OU=3D#1315687474703a2f2f7777772e4341636572742e6f7267,CN=3D#131343416365727=
420436c617373203320526f6f74&#39;, issuer `O=3D#1307526f6f74204341,OU=3D#131=
5687474703a2f2f7777772e6361636572742e6f7267,CN=3D#1319434120436572742053696=
76e696e6720417574686f72697479,EMAIL=3D#1612737570706f7274406361636572742e6f=
7267&#39;, RSA key 4096 bits, signed using RSA-MD5 (broken!), activated `20=
05-10-14 07:36:55 UTC&#39;, expires `2033-03-28 07:36:55 UTC&#39;, SHA-1 fi=
ngerprint `db4c4269073fe9c2a37d890a5c1b18c4184e2a2d&#39;<br>=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 Verifying...(null): verify_status: 1026 expecte=
d: 0<br>=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Cleanup...done<br>Exit s=
tatus..<br>FAIL: chainverify<br>....<br>....<br>crq_key_id |&lt;2&gt;| ASSE=
RT: /builds/adlai/userland-gnutls/components/gnutls/gnutls-2.8.6/lib/x509/c=
rq.c:2343<br>Key[RSA] generation ok: 0<br>Key ids are identical. OK.<br>Key=
[DSA] generation ok: 0<br>Key ids are identical. OK.<br>Self test `./crq_ke=
y_id&#39; finished with 4 errors<br>FAIL: crq_key_id<br>gnutls_x509_privkey=
_sign_hash<br>gnutls_x509_crt_get_verify_algorithm<br>loop 0<br>loop 1<br>S=
elf test `./x509sign-verify&#39; finished with 2 errors<br>FAIL: x509sign-v=
erify<br>...<br>...<br>client: Handshake failed<br>GNUTLS ERROR: A TLS pack=
et with unexpected length was received.<br>server: ready. Listening to port=
 &#39;5556&#39;.<br>Self test `./x509self&#39; finished with 1 errors<br>se=
rver: ready. Listening to port &#39;5556&#39;.<br>Launched, generating DH p=
arameters...<br>server: connection from 127.0.0.1, port 37430<br>Self test =
`./x509self&#39; finished with 1 errors<br>FAIL: x509self<br>....<br>....<b=
r>client: Handshake failed<br>GNUTLS ERROR: A TLS packet with unexpected le=
ngth was received.<br>server: ready. Listening to port &#39;5556&#39;.<br>S=
elf test `./x509dn&#39; finished with 1 errors<br>server: client failed wit=
h exit status 1<br>server: ready. Listening to port &#39;5556&#39;.<br>Laun=
ched, generating DH parameters...<br>server: connection from 127.0.0.1, por=
t 46399<br>Self test `./x509dn&#39; finished with 2 errors<br>FAIL: x509dn<=
br><br></div>This is for running self test 2.8.6 gnuTLS.=C2=A0 Has anyone s=
een this problem or know how to solve?<br><br></div>Thanks,<br></div>Mat Tr=
oi<br></div>
</blockquote></div><br></div>

--001a113cc356b12aa905117f8b13--

