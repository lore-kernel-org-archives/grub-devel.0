Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hfdO1-0004eB-LO
	for mharc-grub-devel@gnu.org; Tue, 25 Jun 2019 00:48:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60158)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <jasonkushmaul@gmail.com>) id 1hfdNy-0004e5-Al
 for grub-devel@gnu.org; Tue, 25 Jun 2019 00:48:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <jasonkushmaul@gmail.com>) id 1hfdNv-0007SF-Sb
 for grub-devel@gnu.org; Tue, 25 Jun 2019 00:48:50 -0400
Received: from mail-io1-xd2c.google.com ([2607:f8b0:4864:20::d2c]:37765)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <jasonkushmaul@gmail.com>)
 id 1hfdNv-0007QZ-K9
 for grub-devel@gnu.org; Tue, 25 Jun 2019 00:48:47 -0400
Received: by mail-io1-xd2c.google.com with SMTP id e5so849920iok.4
 for <grub-devel@gnu.org>; Mon, 24 Jun 2019 21:48:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=0dWgRCSicU064mAXcg41cK+hZH5k8srs1FEE17fKqfI=;
 b=nBGCIxkYeti9DNg9tInSf1VEp2tcgjZPWqr1RGoyhoD/5swO8I9Wb+S1vEib0Z7Zoo
 p/vjG7Jb+BQJHTRwG6Ew+qP9aQuv7lmfku8XFF+b52CqkD/mDD6zG04B3VbQAd/GoOYh
 2Ifbxx1U4CWx/sDgKXzqxoF8JJkkQG8X+dWohSjKTLDBGbuGpGwm/w2WW/k91b0I2gCd
 bsPu2sW6W42yDFluLEEUraFArQCK7+vLUKPEJfvvMj0JwPhpTO09eFgt516fJeNmB9T+
 osbDuCSiiUpEi5MMYlR2LqB14Vp/MpXOHKulrR1dpnLadiOb65R+B0F03E1cFeUXFPxl
 aM6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=0dWgRCSicU064mAXcg41cK+hZH5k8srs1FEE17fKqfI=;
 b=Vxq3sGktx0EwjyGgHhlcPJMp7Uw6xuDRAGi8/eZySsJQY1TuYXpPgjMCVwZIRqIqYR
 5PWg+pXFOETteORKewMcp/KnZaOWLeWIE6gt0VuyWHjbP47T0A9D1uoDb1g7zNgwX3jW
 g8Er3MBW0aGx8UumVWfbmT9tF47wjtkbE4SuLDWb/5dkAOstxdAKydTcMIitAifxEIQP
 Wm0WlffPIVqeY5Fg8dPBNkelLfUMIDzPFaj4ePV0Oozcp2oNy29APm2CeuPtCH2U66Sh
 Pa4rFoywL65P3dzhhdb6hKvghXmR4YDE5OalTRcCFclRG3wwC8TjlQ6M0h4fytvgNmy4
 zraw==
X-Gm-Message-State: APjAAAWApaPJnthdBnQhcd/QVDiH44wIhskFfVmxrG0WQZ2mF47Pujn0
 Tq8tBQ7KyadAtQcc5bE8OCxliphITN5Qv7/YzpN1gsOv
X-Google-Smtp-Source: APXvYqyBJgflVRwDKCKRI0gB3neTfGyBeEuWIQTzV/2tne60PClN0Jjio54yMoozfd+U1OTvoQ2/3NB+rGzk1eDxFNY=
X-Received: by 2002:a6b:7602:: with SMTP id g2mr26749328iom.82.1561438125390; 
 Mon, 24 Jun 2019 21:48:45 -0700 (PDT)
MIME-Version: 1.0
From: Jason Kushmaul <jasonkushmaul@gmail.com>
Date: Tue, 25 Jun 2019 00:48:34 -0400
Message-ID: <CAOvZ_VgbHwtLvwJ2EuHAcYabzLZyeMe_wLqhe25F1JcX91qmxw@mail.gmail.com>
Subject: Re: cryptodisk enabled returns to rescue prompt
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="000000000000cd9fe9058c1ea428"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::d2c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Jun 2019 04:48:52 -0000

--000000000000cd9fe9058c1ea428
Content-Type: multipart/alternative; boundary="000000000000cd9fe5058c1ea426"

--000000000000cd9fe5058c1ea426
Content-Type: text/plain; charset="UTF-8"

Hello,

I'm new to the list.  I've been working on this myself for personal
reasons.  I think this should be viewed as an accessibility issue, not as a
convenience.  Those that have motor impairments have a very difficult time
booting their machines without a reboot, or rescue.

Please see my patch attached which adds documentation, configuration, and
implementation.  The patch is against master
(4e7b5bb3be69633ed860cb74b0ef2c84a839523d) but I can change that if you
like.
I tested this in a virtualbox.

If a more formal request is needed, I prepared this before finding this
existing post:

**************************************
FEATURE
**************************************
Add LUKS full disk encryption passphrase retry config and logic, providing
accessibility to people with motor impairments, Parkinson's, etc.

**************************************
JUSTIFICATION
**************************************
As of master (4e7b5bb3be69633ed860cb74b0ef2c84a839523d), I've found no
other tickets mentioning this.

When cryptodisk attempts to recover the key, it asks for the passphrase,
just once.  You are required to reboot, or know how to recover grub
yourself manually.

Many people enjoy the confidence of encrypting their full disk, including
/boot. However, for those who may be plagued with motor impairment, shaking
of hands, twitches in the fingers as they type, one would have severe
barriers to enjoying that same level of security due to bneing required to
type a passphrase once, and getting it right without having to reboot again.

I know there is a concern for security.  This configuration would default
to 1 attempt as it is today, and those who chose, may choose any amount
they like up to 256.  Defaulting to 1 will maintain exactly the same
behavior for users upgrading.

**************************************
STEPS TO REPRODUCE
**************************************
Steps:
* Setup
* Observation

Setup:
* Encrypt the full disk using luks so that the /boot is contained in luks
disk.
* Use a passphrase 32 characters long with an equal distribution of
[0-9a-zA-Z] and specials.
* Boot and wait for passphrase prompt.

Observation:
Enter the incorrect password and hit enter.  You are not asked to retry, or
allowed to configure it before install  of grub on the full disk crypto
setup.  You must then type the full blown steps to ask again, or simply
CTL-ALT-DEL and wait 45 more seconds...

With the patches, one can configure with a "-t" and a number of retry
attempts.  They will see the same prompt, see a notification about key
recovery in progress, and if incorrect, another message stating such, but
then be prompted again on failure.

**************************************
SUMMARY
**************************************
Those with motor impairments have a barrier preventing them from enjoying
 LUKS full disk encryption with strong passphrases.  Causing them a need to
reboot until correct.

This is easy to reproduce, but a little more difficult to realize how
people with impaired motor function would struggle.

The changes in this patch offer a configurable way to increase the number
of attempts from 1, to any number <= 256, but maintains the default
behavior as all users expect, which is just 1 attempt.

--000000000000cd9fe5058c1ea426
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello,</div><div><br></div><div>I&#39;m new to the li=
st.=C2=A0 I&#39;ve been working on this myself for personal reasons.=C2=A0 =
I think this should be viewed as an accessibility issue, not as a convenien=
ce.=C2=A0 Those that have motor impairments have a very difficult time boot=
ing their machines without a reboot, or rescue.</div><div><br></div><div>Pl=
ease see my patch attached which adds documentation, configuration, and imp=
lementation.=C2=A0 The patch is against master (4e7b5bb3be69633ed860cb74b0e=
f2c84a839523d) but I can change that if you like.<br></div><div>I tested th=
is in a virtualbox.<br></div><div><br></div><div>If a more formal request i=
s needed, I prepared this before finding this existing post:</div><div><br>=
</div><div>**************************************<br>FEATURE<br>***********=
***************************<br>Add LUKS full disk encryption passphrase ret=
ry config and logic, providing accessibility to people with motor impairmen=
ts, Parkinson&#39;s, etc.<br><br>**************************************<br>=
JUSTIFICATION<br>**************************************<br>As of master (4e=
7b5bb3be69633ed860cb74b0ef2c84a839523d), I&#39;ve found no other tickets me=
ntioning this.<br><br>When cryptodisk attempts to recover the key, it asks =
for the passphrase, just once.=C2=A0 You are required to reboot, or know ho=
w to recover grub yourself manually.<br><br>Many people enjoy the confidenc=
e of encrypting their full disk, including /boot. However, for those who ma=
y be plagued with motor impairment, shaking of hands, twitches in the finge=
rs as they type, one would have severe barriers to enjoying that same level=
 of security due to bneing required to type a passphrase once, and getting =
it right without having to reboot again.<br><br>I know there is a concern f=
or security.=C2=A0 This configuration would default to 1 attempt as it is t=
oday, and those who chose, may choose any amount they like up to 256.=C2=A0=
 Defaulting to 1 will maintain exactly the same behavior for users upgradin=
g.<br></div><div><br></div><div>**************************************<br>S=
TEPS TO REPRODUCE<br>**************************************<br>Steps:<br>* =
Setup<br>* Observation<br><br>Setup:<br>* Encrypt the full disk using luks =
so that the /boot is contained in luks disk.<br>* Use a passphrase 32 chara=
cters long with an equal distribution of [0-9a-zA-Z] and specials.<br>* Boo=
t and wait for passphrase prompt.<br><br>Observation:<br>Enter the incorrec=
t password and hit enter.=C2=A0 You are not asked to retry, or allowed to c=
onfigure it before install =C2=A0of grub on the full disk crypto setup.=C2=
=A0 You must then type the full blown steps to ask again, or simply CTL-ALT=
-DEL and wait 45 more seconds...<br><br>With the patches, one can configure=
 with a &quot;-t&quot; and a number of retry attempts.=C2=A0 They will see =
the same prompt, see a notification about key recovery in progress, and if =
incorrect, another message stating such, but then be prompted again on fail=
ure.<br><br>**************************************<br>SUMMARY<br>**********=
****************************<br>Those with motor impairments have a barrier=
 preventing them from enjoying =C2=A0LUKS full disk encryption with strong =
passphrases.=C2=A0 Causing them a need to reboot until correct.<br><br>This=
 is easy to reproduce, but a little more difficult to realize how people wi=
th impaired motor function would struggle.<br><br>The changes in this patch=
 offer a configurable way to increase the number of attempts from 1, to any=
 number &lt;=3D 256, but maintains the default behavior as all users expect=
, which is just 1 attempt.</div><div><br></div><div><br></div><div><br></di=
v></div>

--000000000000cd9fe5058c1ea426--

--000000000000cd9fe9058c1ea428
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="master_luks_key_recover_with_attempts.patch"
Content-Disposition: attachment; 
	filename="master_luks_key_recover_with_attempts.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jxbbomho0>
X-Attachment-Id: f_jxbbomho0

ZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggMzA4YjI1
MDc0Li4wMGRmNDlmYTEgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1
Yi50ZXhpCkBAIC0xNTA4LDYgKzE1MDgsMTEgQEAgY2hlY2sgZm9yIGVuY3J5cHRlZCBkaXNrcyBh
bmQgZ2VuZXJhdGUgYWRkaXRpb25hbCBjb21tYW5kcyBuZWVkZWQgdG8gYWNjZXNzCiB0aGVtIGR1
cmluZyBib290LiAgTm90ZSB0aGF0IGluIHRoaXMgY2FzZSB1bmF0dGVuZGVkIGJvb3QgaXMgbm90
IHBvc3NpYmxlCiBiZWNhdXNlIEdSVUIgd2lsbCB3YWl0IGZvciBwYXNzcGhyYXNlIHRvIHVubG9j
ayBlbmNyeXB0ZWQgY29udGFpbmVyLgogCitAaXRlbSBHUlVCX0NSWVBUT0RJU0tfQVRURU1QVFMK
K0lmIHNldCwgQGNvbW1hbmR7Z3J1Yi1pbnN0YWxsfSB3aWxsIGFsbG93IHRoZSBwcm92aWRlZCBu
dW1iZXIgb2YgYXR0ZW1wdHMKK29uIGtleSByZWNvdmVyeS4gIFRoZSBkZWZhdWx0IGlmIG5vdCBw
cmVzZW50LCBvciBvdXRzaWRlIG9mIFsxLDI1Nl0gaXMgMS4KK0N1cnJlbnRseSBvbmx5IHN1cHBv
cnRlZCBmb3IgTFVLUy4KKwogQGl0ZW0gR1JVQl9JTklUX1RVTkUKIFBsYXkgYSB0dW5lIG9uIHRo
ZSBzcGVha2VyIHdoZW4gR1JVQiBzdGFydHMuICBUaGlzIGlzIHBhcnRpY3VsYXJseSB1c2VmdWwK
IGZvciB1c2VycyB1bmFibGUgdG8gc2VlIHRoZSBzY3JlZW4uICBUaGUgdmFsdWUgb2YgdGhpcyBv
cHRpb24gaXMgcGFzc2VkCkBAIC00MTk0LDEyICs0MTk5LDEzIEBAIEFsaWFzIGZvciBAY29kZXto
YXNoc3VtIC0taGFzaCBjcmMzMiBhcmcgQGRvdHN7fX0uIFNlZSBjb21tYW5kIEBjb21tYW5ke2hh
c2hzdW19CiBAbm9kZSBjcnlwdG9tb3VudAogQHN1YnNlY3Rpb24gY3J5cHRvbW91bnQKIAotQGRl
ZmZuIENvbW1hbmQgY3J5cHRvbW91bnQgZGV2aWNlfEBvcHRpb257LXV9IHV1aWR8QG9wdGlvbnst
YX18QG9wdGlvbnstYn0KK0BkZWZmbiBDb21tYW5kIGNyeXB0b21vdW50IFtAb3B0aW9uey10fSB0
cmllc10gZGV2aWNlfEBvcHRpb257LXV9IHV1aWR8QG9wdGlvbnstYX18QG9wdGlvbnstYn0KIFNl
dHVwIGFjY2VzcyB0byBlbmNyeXB0ZWQgZGV2aWNlLiBJZiBuZWNlc3NhcnksIHBhc3NwaHJhc2UK
IGlzIHJlcXVlc3RlZCBpbnRlcmFjdGl2ZWx5LiBPcHRpb24gQHZhcntkZXZpY2V9IGNvbmZpZ3Vy
ZXMgc3BlY2lmaWMgZ3J1YiBkZXZpY2UKIChAcHhyZWZ7TmFtaW5nIGNvbnZlbnRpb259KTsgb3B0
aW9uIEBvcHRpb257LXV9IEB2YXJ7dXVpZH0gY29uZmlndXJlcyBkZXZpY2UKIHdpdGggc3BlY2lm
aWVkIEB2YXJ7dXVpZH07IG9wdGlvbiBAb3B0aW9uey1hfSBjb25maWd1cmVzIGFsbCBkZXRlY3Rl
ZCBlbmNyeXB0ZWQKLWRldmljZXM7IG9wdGlvbiBAb3B0aW9uey1ifSBjb25maWd1cmVzIGFsbCBn
ZWxpIGNvbnRhaW5lcnMgdGhhdCBoYXZlIGJvb3QgZmxhZyBzZXQuCitkZXZpY2VzOyBvcHRpb24g
QG9wdGlvbnstYn0gY29uZmlndXJlcyBhbGwgZ2VsaSBjb250YWluZXJzIHRoYXQgaGF2ZSBib290
IGZsYWcgc2V0Oworb3B0aW9uIEBvcHRpb257LXR9LCBsdWtzIG9ubHksIGNvbmZpZ3VyZXMgcGFz
c3BocmFzZSByZXRyeSBhdHRlbXB0cywgZGVmYXVsdGluZyB0byAxLgogCiBHUlVCIHN1cG9ydHMg
ZGV2aWNlcyBlbmNyeXB0ZWQgdXNpbmcgTFVLUyBhbmQgZ2VsaS4gTm90ZSB0aGF0IG5lY2Vzc2Fy
eSBtb2R1bGVzIChAdmFye2x1a3N9IGFuZCBAdmFye2dlbGl9KSBoYXZlIHRvIGJlIGxvYWRlZCBt
YW51YWxseSBiZWZvcmUgdGhpcyBjb21tYW5kIGNhbgogYmUgdXNlZC4KZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpp
bmRleCA1MDM3NzY4ZmMuLjNiOTBlNTUwZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5
cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtNDEsNiArNDEs
NyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBvcHRpb25zW10gPQogICAg
IC8qIFRSQU5TTEFUT1JTOiBJdCdzIHN0aWxsIHJlc3RyaWN0ZWQgdG8gY3J5cHRvZGlza3Mgb25s
eS4gICovCiAgICAgeyJhbGwiLCAnYScsIDAsIE5fKCJNb3VudCBhbGwuIiksIDAsIDB9LAogICAg
IHsiYm9vdCIsICdiJywgMCwgTl8oIk1vdW50IGFsbCB2b2x1bWVzIHdpdGggYGJvb3QnIGZsYWcg
c2V0LiIpLCAwLCAwfSwKKyAgICB7InRyaWVzIiwgJ3QnLCAwLCBOXygiTWF4IHBhc3NwaHJhc2Ug
YXR0ZW1wdHMuIiksIDAsIEdSVUJfS0VZX0FSR30sCiAgICAgezAsIDAsIDAsIDAsIDAsIDB9CiAg
IH07CiAKQEAgLTgwNyw2ICs4MDgsNyBAQCBncnViX3V0aWxfY3J5cHRvZGlza19nZXRfdXVpZCAo
Z3J1Yl9kaXNrX3QgZGlzaykKIAogI2VuZGlmCiAKK3Vuc2lnbmVkIG1heF9hdHRlbXB0czsKIHN0
YXRpYyBpbnQgY2hlY2tfYm9vdCwgaGF2ZV9pdDsKIHN0YXRpYyBjaGFyICpzZWFyY2hfdXVpZDsK
IApAQCAtODIwLDcgKzgyMiw3IEBAIGNyeXB0b2Rpc2tfY2xvc2UgKGdydWJfY3J5cHRvZGlza190
IGRldikKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLWdydWJfY3J5cHRvZGlza19zY2FuX2Rldmlj
ZV9yZWFsIChjb25zdCBjaGFyICpuYW1lLCBncnViX2Rpc2tfdCBzb3VyY2UpCitncnViX2NyeXB0
b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbChjb25zdCBjaGFyICpuYW1lLCBncnViX2Rpc2tfdCBzb3Vy
Y2UpCiB7CiAgIGdydWJfZXJyX3QgZXJyOwogICBncnViX2NyeXB0b2Rpc2tfdCBkZXY7CkBAIC05
MzMsNyArOTM1LDIzIEBAIGdydWJfY21kX2NyeXB0b21vdW50IChncnViX2V4dGNtZF9jb250ZXh0
X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiphcmdzKQogCiAgIGlmIChhcmdjIDwgMSAmJiAhc3Rh
dGVbMV0uc2V0ICYmICFzdGF0ZVsyXS5zZXQpCiAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJf
RVJSX0JBRF9BUkdVTUVOVCwgImRldmljZSBuYW1lIHJlcXVpcmVkIik7Ci0KKyAgCisgIC8qIERl
ZmF1bHQgdG8gb3JpZ2luYWwgYmVoYXZpb3Igb2YgMSBhdHRlbXB0ICovCisgIG1heF9hdHRlbXB0
cyA9IDE7CisgIGlmIChzdGF0ZVszXS5zZXQpCisgIHsKKyAgICAgIGNvbnN0IGNoYXIgKm1heF9h
dHRlbXB0c19zdHIgPSBzdGF0ZVszXS5hcmc7CisgICAgICBpZiAobWF4X2F0dGVtcHRzX3N0cikK
KyAgICAgIHsKKyAgICAgICAgICBjaGFyICplbmQgPSBOVUxMOworICAgICAgICAgIGxvbmcgIHRt
cGwgPSBncnViX3N0cnRvbCAobWF4X2F0dGVtcHRzX3N0ciwgJmVuZCwgMTApOworICAgICAgICAg
IGlmICh0bXBsID4gMCAmJiB0bXBsIDw9IDI1NikgCisgICAgICAgICAgeworICAgICAgICAgICAg
ICBtYXhfYXR0ZW1wdHMgPSAodW5zaWduZWQpIHRtcGw7CisgICAgICAgICAgfQorICAgICAgfQor
ICB9CisgIAogICBoYXZlX2l0ID0gMDsKICAgaWYgKHN0YXRlWzBdLnNldCkKICAgICB7CkBAIC0x
MTQxLDcgKzExNTksNyBAQCBHUlVCX01PRF9JTklUIChjcnlwdG9kaXNrKQogewogICBncnViX2Rp
c2tfZGV2X3JlZ2lzdGVyICgmZ3J1Yl9jcnlwdG9kaXNrX2Rldik7CiAgIGNtZCA9IGdydWJfcmVn
aXN0ZXJfZXh0Y21kICgiY3J5cHRvbW91bnQiLCBncnViX2NtZF9jcnlwdG9tb3VudCwgMCwKLQkJ
CSAgICAgIE5fKCJTT1VSQ0V8LXUgVVVJRHwtYXwtYiIpLAorICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBOXygiWy10XSBTT1VSQ0V8LXUgVVVJRHwtYXwtYiIpLAogCQkJICAgICAgTl8oIk1v
dW50IGEgY3J5cHRvIGRldmljZS4iKSwgb3B0aW9ucyk7CiAgIGdydWJfcHJvY2ZzX3JlZ2lzdGVy
ICgibHVrc19zY3JpcHQiLCAmbHVrc19zY3JpcHQpOwogfQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2Rpc2svbHVrcy5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHVrcy5jCmluZGV4IDg2YzUwYzYxMi4uMDJi
OTk5ZjA3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9sdWtzLmMKKysrIGIvZ3J1Yi1jb3Jl
L2Rpc2svbHVrcy5jCkBAIC0zMDgsMTAgKzMwOCwxMCBAQCBjb25maWd1cmVfY2lwaGVycyAoZ3J1
Yl9kaXNrX3QgZGlzaywgY29uc3QgY2hhciAqY2hlY2tfdXVpZCwKIH0KIAogc3RhdGljIGdydWJf
ZXJyX3QKLWx1a3NfcmVjb3Zlcl9rZXkgKGdydWJfZGlza190IHNvdXJjZSwKLQkJICBncnViX2Ny
eXB0b2Rpc2tfdCBkZXYpCitsdWtzX3JlY292ZXJfa2V5X2F0dGVtcHQgKGdydWJfZGlza190IHNv
dXJjZSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9jcnlwdG9kaXNrX3QgZGV2LAor
ICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgZ3J1Yl9sdWtzX3BoZHIgaGVhZGVyKQog
ewotICBzdHJ1Y3QgZ3J1Yl9sdWtzX3BoZHIgaGVhZGVyOwogICBncnViX3NpemVfdCBrZXlzaXpl
OwogICBncnViX3VpbnQ4X3QgKnNwbGl0X2tleSA9IE5VTEw7CiAgIGNoYXIgcGFzc3BocmFzZVtN
QVhfUEFTU1BIUkFTRV0gPSAiIjsKQEAgLTMyMiwxMCArMzIyLDYgQEAgbHVrc19yZWNvdmVyX2tl
eSAoZ3J1Yl9kaXNrX3Qgc291cmNlLAogICBncnViX3NpemVfdCBtYXhfc3RyaXBlcyA9IDE7CiAg
IGNoYXIgKnRtcDsKIAotICBlcnIgPSBncnViX2Rpc2tfcmVhZCAoc291cmNlLCAwLCAwLCBzaXpl
b2YgKGhlYWRlciksICZoZWFkZXIpOwotICBpZiAoZXJyKQotICAgIHJldHVybiBlcnI7Ci0KICAg
Z3J1Yl9wdXRzXyAoTl8oIkF0dGVtcHRpbmcgdG8gZGVjcnlwdCBtYXN0ZXIga2V5Li4uIikpOwog
ICBrZXlzaXplID0gZ3J1Yl9iZV90b19jcHUzMiAoaGVhZGVyLmtleUJ5dGVzKTsKICAgaWYgKGtl
eXNpemUgPiBHUlVCX0NSWVBUT0RJU0tfTUFYX0tFWUxFTikKQEAgLTQ2Nyw2ICs0NjMsMzEgQEAg
bHVrc19yZWNvdmVyX2tleSAoZ3J1Yl9kaXNrX3Qgc291cmNlLAogICByZXR1cm4gR1JVQl9BQ0NF
U1NfREVOSUVEOwogfQogCisKK2V4dGVybiB1bnNpZ25lZCBtYXhfYXR0ZW1wdHM7CitzdGF0aWMg
Z3J1Yl9lcnJfdAorbHVrc19yZWNvdmVyX2tleSAoZ3J1Yl9kaXNrX3Qgc291cmNlLAorICAgICAg
ICAgICAgICAgICAgZ3J1Yl9jcnlwdG9kaXNrX3QgZGV2KQoreworICAgIGdydWJfZXJyX3QgZXJy
OworICAgIHN0cnVjdCBncnViX2x1a3NfcGhkciBoZWFkZXI7CisgICAgZXJyID0gZ3J1Yl9kaXNr
X3JlYWQgKHNvdXJjZSwgMCwgMCwgc2l6ZW9mIChoZWFkZXIpLCAmaGVhZGVyKTsKKyAgICBpZiAo
ZXJyKQorICAgICAgICByZXR1cm4gZXJyOworICAgIAorICAgIGlmICghbWF4X2F0dGVtcHRzIHx8
IG1heF9hdHRlbXB0cyA+IDI1NikKKyAgICAgIG1heF9hdHRlbXB0cyA9IDE7CisgICAgZXJyID0g
R1JVQl9FUlJfRklMRV9OT1RfRk9VTkQ7CisgICAgZm9yICh1bnNpZ25lZCBhdHRlbXB0ID0gMDsg
YXR0ZW1wdCA8IG1heF9hdHRlbXB0czsgYXR0ZW1wdCsrKQorICAgIHsKKyAgICAgICAgZ3J1Yl9l
cnJubyA9IEdSVUJfRVJSX05PTkU7CisgICAgICAgIGVyciA9IGx1a3NfcmVjb3Zlcl9rZXlfYXR0
ZW1wdChzb3VyY2UsIGRldiwgaGVhZGVyKTsKKyAgICAgICAgaWYgKGVyciAhPSBHUlVCX0VSUl9B
Q0NFU1NfREVOSUVEKQorICAgICAgICAgICAgYnJlYWs7CisgICAgfQorICAgIHJldHVybiBlcnI7
Cit9CisKIHN0cnVjdCBncnViX2NyeXB0b2Rpc2tfZGV2IGx1a3NfY3J5cHRvID0gewogICAuc2Nh
biA9IGNvbmZpZ3VyZV9jaXBoZXJzLAogICAucmVjb3Zlcl9rZXkgPSBsdWtzX3JlY292ZXJfa2V5
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAvYXJvcy9jb25maWcuYyBiL2dydWItY29yZS9v
c2RlcC9hcm9zL2NvbmZpZy5jCmluZGV4IGM4MmQwZWE4ZS4uNjgzODIzMjMzIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvb3NkZXAvYXJvcy9jb25maWcuYworKysgYi9ncnViLWNvcmUvb3NkZXAvYXJv
cy9jb25maWcuYwpAQCAtNzMsNiArNzMsMjIgQEAgZ3J1Yl91dGlsX2xvYWRfY29uZmlnIChzdHJ1
Y3QgZ3J1Yl91dGlsX2NvbmZpZyAqY2ZnKQogICB2ID0gZ2V0ZW52ICgiR1JVQl9FTkFCTEVfQ1JZ
UFRPRElTSyIpOwogICBpZiAodiAmJiB2WzBdID09ICd5JyAmJiB2WzFdID09ICdcMCcpCiAgICAg
Y2ZnLT5pc19jcnlwdG9kaXNrX2VuYWJsZWQgPSAxOworICAKKyAgY2ZnLT5jcnlwdG9kaXNrX2F0
dGVtcHRzID0gMTsKKyAgdiA9IGdldGVudigiR1JVQl9DUllQVE9ESVNLX0FUVEVNUFRTIik7Cisg
IGlmICh2KQorICAgIHsKKyAgICAgIGNoYXIgKmVuZCA9IE5VTEw7CisgICAgICBsb25nIGF0dGVt
cHRzID0gZ3J1Yl9zdHJ0b2wodiwgJmVuZCwgMTApOworICAgICAgaWYgKGF0dGVtcHRzID4gMCAm
JiBhdHRlbXB0cyA8PSAyNTYpCisgICAgICAgIHsKKyAgICAgICAgICBjZmctPmNyeXB0b2Rpc2tf
YXR0ZW1wdHMgPSAodW5zaWduZWQpIGF0dGVtcHRzOworICAgICAgICB9CisgICAgICBlbHNlCisg
ICAgICAgIHsKKyAgICAgICAgICBncnViX3V0aWxfd2FybiAoXygiZ3J1Yl91dGlsX2xvYWRfY29u
ZmlnOiBHUlVCX0NSWVBUT0RJU0tfQVRURU1QVFMgbXVzdCBiZSBwb3N0aXZlIGFuZCBsZXNzIHRo
YW4gMjU2IikpOworICAgICAgICB9CisgICAgfQogCiAgIHYgPSBnZXRlbnYgKCJHUlVCX0RJU1RS
SUJVVE9SIik7CiAgIGlmICh2KQpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvY29u
ZmlnLmMgYi9ncnViLWNvcmUvb3NkZXAvdW5peC9jb25maWcuYwppbmRleCA2NWVmZmE5ZjMuLjNj
ZjBmMjFjNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL3VuaXgvY29uZmlnLmMKKysrIGIv
Z3J1Yi1jb3JlL29zZGVwL3VuaXgvY29uZmlnLmMKQEAgLTc4LDYgKzc4LDIyIEBAIGdydWJfdXRp
bF9sb2FkX2NvbmZpZyAoc3RydWN0IGdydWJfdXRpbF9jb25maWcgKmNmZykKICAgaWYgKHYgJiYg
dlswXSA9PSAneScgJiYgdlsxXSA9PSAnXDAnKQogICAgIGNmZy0+aXNfY3J5cHRvZGlza19lbmFi
bGVkID0gMTsKIAorICBjZmctPmNyeXB0b2Rpc2tfYXR0ZW1wdHMgPSAxOworICB2ID0gZ2V0ZW52
KCJHUlVCX0NSWVBUT0RJU0tfQVRURU1QVFMiKTsKKyAgaWYgKHYpCisgIHsKKyAgICAgIGNoYXIg
KmVuZCA9IE5VTEw7CisgICAgICBsb25nIGF0dGVtcHRzID0gZ3J1Yl9zdHJ0b2wodiwgJmVuZCwg
MTApOworICAgICAgaWYgKGF0dGVtcHRzID4gMCAmJiBhdHRlbXB0cyA8PSAyNTYpCisgICAgICB7
CisgICAgICAgICAgY2ZnLT5jcnlwdG9kaXNrX2F0dGVtcHRzID0gKHVuc2lnbmVkKSBhdHRlbXB0
czsKKyAgICAgIH0KKyAgICAgIGVsc2UKKyAgICAgIHsKKyAgICAgICAgICBncnViX3V0aWxfd2Fy
biAoXygiZ3J1Yl91dGlsX2xvYWRfY29uZmlnOiBHUlVCX0NSWVBUT0RJU0tfQVRURU1QVFMgbXVz
dCBiZSBwb3N0aXZlIGFuZCBsZXNzIHRoYW4gMjU2IikpOworICAgICAgfQorICB9CisKICAgdiA9
IGdldGVudiAoIkdSVUJfRElTVFJJQlVUT1IiKTsKICAgaWYgKHYpCiAgICAgY2ZnLT5ncnViX2Rp
c3RyaWJ1dG9yID0geHN0cmR1cCAodik7CkBAIC0xMDUsOCArMTIxLDggQEAgZ3J1Yl91dGlsX2xv
YWRfY29uZmlnIChzdHJ1Y3QgZ3J1Yl91dGlsX2NvbmZpZyAqY2ZnKQogICAgICAgKnB0cisrID0g
KmlwdHI7CiAgICAgfQogCi0gIHN0cmNweSAocHRyLCAiJzsgcHJpbnRmIFwiR1JVQl9FTkFCTEVf
Q1JZUFRPRElTSz0lc1xcbkdSVUJfRElTVFJJQlVUT1I9JXNcXG5cIiAiCi0JICAiXCIkR1JVQl9F
TkFCTEVfQ1JZUFRPRElTS1wiIFwiJEdSVUJfRElTVFJJQlVUT1JcIiIpOworICBzdHJjcHkgKHB0
ciwgIic7IHByaW50ZiBcIkdSVUJfQ1JZUFRPRElTS19BVFRFTVBUUz0lc1xcbkdSVUJfRU5BQkxF
X0NSWVBUT0RJU0s9JXNcXG5HUlVCX0RJU1RSSUJVVE9SPSVzXFxuXCIgIgorICAiXCIkR1JVQl9D
UllQVE9ESVNLX0FUVEVNUFRTXCIgXCIkR1JVQl9FTkFCTEVfQ1JZUFRPRElTS1wiIFwiJEdSVUJf
RElTVFJJQlVUT1JcIiIpOwogCiAgIGFyZ3ZbMl0gPSBzY3JpcHQ7CiAgIGFyZ3ZbM10gPSAnXDAn
OwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL29zZGVwL3dpbmRvd3MvY29uZmlnLmMgYi9ncnViLWNv
cmUvb3NkZXAvd2luZG93cy9jb25maWcuYwppbmRleCA5MjhhYjFhNDkuLjJlMzgwOGYyMiAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL3dpbmRvd3MvY29uZmlnLmMKKysrIGIvZ3J1Yi1jb3Jl
L29zZGVwL3dpbmRvd3MvY29uZmlnLmMKQEAgLTQxLDYgKzQxLDIyIEBAIGdydWJfdXRpbF9sb2Fk
X2NvbmZpZyAoc3RydWN0IGdydWJfdXRpbF9jb25maWcgKmNmZykKICAgaWYgKHYgJiYgdlswXSA9
PSAneScgJiYgdlsxXSA9PSAnXDAnKQogICAgIGNmZy0+aXNfY3J5cHRvZGlza19lbmFibGVkID0g
MTsKIAorICBjZmctPmNyeXB0b2Rpc2tfYXR0ZW1wdHMgPSAxOworICB2ID0gZ2V0ZW52KCJHUlVC
X0NSWVBUT0RJU0tfQVRURU1QVFMiKTsKKyAgaWYgKHYpCisgIHsKKyAgICAgIGNoYXIgKmVuZCA9
IE5VTEw7CisgICAgICBsb25nIGF0dGVtcHRzID0gZ3J1Yl9zdHJ0b2wodiwgJmVuZCwgMTApOwor
ICAgICAgaWYgKGF0dGVtcHRzID4gMCAmJiBhdHRlbXB0cyA8PSAyNTYpCisgICAgICB7CisgICAg
ICAgICAgY2ZnLT5jcnlwdG9kaXNrX2F0dGVtcHRzID0gKHVuc2lnbmVkKSBhdHRlbXB0czsKKyAg
ICAgIH0KKyAgICAgIGVsc2UKKyAgICAgIHsKKyAgICAgICAgICBncnViX3V0aWxfd2FybiAoXygi
Z3J1Yl91dGlsX2xvYWRfY29uZmlnOiBHUlVCX0NSWVBUT0RJU0tfQVRURU1QVFMgbXVzdCBiZSBw
b3N0aXZlIGFuZCBsZXNzIHRoYW4gMjU2IikpOworICAgICAgfQorICB9CisKICAgdiA9IGdldGVu
diAoIkdSVUJfRElTVFJJQlVUT1IiKTsKICAgaWYgKHYpCiAgICAgY2ZnLT5ncnViX2Rpc3RyaWJ1
dG9yID0geHN0cmR1cCAodik7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZW11L2NvbmZpZy5o
IGIvaW5jbHVkZS9ncnViL2VtdS9jb25maWcuaAppbmRleCA4NzVkNTg5NmMuLmZkNGNiOWUzMyAx
MDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2VtdS9jb25maWcuaAorKysgYi9pbmNsdWRlL2dydWIv
ZW11L2NvbmZpZy5oCkBAIC0zNiw2ICszNiw3IEBAIGdydWJfdXRpbF9nZXRfbG9jYWxlZGlyICh2
b2lkKTsKIHN0cnVjdCBncnViX3V0aWxfY29uZmlnCiB7CiAgIGludCBpc19jcnlwdG9kaXNrX2Vu
YWJsZWQ7CisgIHVuc2lnbmVkIGNyeXB0b2Rpc2tfYXR0ZW1wdHM7CiAgIGNoYXIgKmdydWJfZGlz
dHJpYnV0b3I7CiB9OwogCmRpZmYgLS1naXQgYS91dGlsL2NvbmZpZy5jIGIvdXRpbC9jb25maWcu
YwppbmRleCBlYmNkZDhmNWUuLjlkNDYwNzEyYyAxMDA2NDQKLS0tIGEvdXRpbC9jb25maWcuYwor
KysgYi91dGlsL2NvbmZpZy5jCkBAIC0zMiw2ICszMiwyMCBAQCBncnViX3V0aWxfcGFyc2VfY29u
ZmlnIChGSUxFICpmLCBzdHJ1Y3QgZ3J1Yl91dGlsX2NvbmZpZyAqY2ZnLCBpbnQgc2ltcGxlKQog
ICAgIHsKICAgICAgIGNvbnN0IGNoYXIgKnB0cjsKICAgICAgIGZvciAocHRyID0gYnVmZmVyOyAq
cHRyICYmIGdydWJfaXNzcGFjZSAoKnB0cik7IHB0cisrKTsKKyAgICAgICAgaWYgKGdydWJfc3Ry
bmNtcCAocHRyLCAiR1JVQl9DUllQVE9ESVNLX0FUVEVNUFRTPSIsCisgICAgICAgICAgICBzaXpl
b2YgKCJHUlVCX0NSWVBUT0RJU0tfQVRURU1QVFM9IikgLSAxKSA9PSAwKQorICAgICAgICAgIHsK
KyAgICAgICAgICAgIHB0ciArPSBzaXplb2YgKCJHUlVCX0NSWVBUT0RJU0tfQVRURU1QVFM9Iikg
LSAxOworICAgICAgICAgICAgY2hhciAqZW5kID0gTlVMTDsKKyAgICAgICAgICAgIGxvbmcgdG1w
bCA9IHN0cnRvbChwdHIsICZlbmQsIDEwKTsKKyAgICAgICAgICAgIGlmICghdG1wbCB8fCB0bXBs
ID4gMjU2KSB7CisgICAgICAgICAgICAgICAgZ3J1Yl91dGlsX3dhcm4gKF8oImdydWJfdXRpbF9w
YXJzZV9jb25maWc6IEdSVUJfQ1JZUFRPRElTS19BVFRFTVBUUyB3YXMgb3V0IG9mIHJhbmdlPSVs
ZCwgZGVmYXVsdGluZyB0byAxIiksIHRtcGwpOworICAgICAgICAgICAgICAgIGNmZy0+Y3J5cHRv
ZGlza19hdHRlbXB0cyA9IDE7CisgICAgICAgICAgICB9CisgICAgICAgICAgICBjZmctPmNyeXB0
b2Rpc2tfYXR0ZW1wdHMgPSB0bXBsOworICAgICAgICAgICAgY29udGludWU7CisgICAgICAgICAg
fQorCiAgICAgICBpZiAoZ3J1Yl9zdHJuY21wIChwdHIsICJHUlVCX0VOQUJMRV9DUllQVE9ESVNL
PSIsCiAJCQlzaXplb2YgKCJHUlVCX0VOQUJMRV9DUllQVE9ESVNLPSIpIC0gMSkgPT0gMCkKIAl7
CmRpZmYgLS1naXQgYS91dGlsL2dydWItaW5zdGFsbC5jIGIvdXRpbC9ncnViLWluc3RhbGwuYwpp
bmRleCA4YTU1YWQ0YjguLjA4MWZjYzQ0NiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWluc3RhbGwu
YworKysgYi91dGlsL2dydWItaW5zdGFsbC5jCkBAIC01MDksNyArNTA5LDcgQEAgaGF2ZV9ib290
ZGV2IChlbnVtIGdydWJfaW5zdGFsbF9wbGF0IHBsKQogfQogCiBzdGF0aWMgdm9pZAotcHJvYmVf
Y3J5cHRvZGlza191dWlkIChncnViX2Rpc2tfdCBkaXNrKQorcHJvYmVfY3J5cHRvZGlza191dWlk
IChncnViX2Rpc2tfdCBkaXNrLCB1bnNpZ25lZCBhdHRlbXB0cykKIHsKICAgZ3J1Yl9kaXNrX21l
bWJlcmxpc3RfdCBsaXN0ID0gTlVMTCwgdG1wOwogCkBAIC01MjAsNyArNTIwLDcgQEAgcHJvYmVf
Y3J5cHRvZGlza191dWlkIChncnViX2Rpc2tfdCBkaXNrKQogICAgIH0KICAgd2hpbGUgKGxpc3Qp
CiAgICAgewotICAgICAgcHJvYmVfY3J5cHRvZGlza191dWlkIChsaXN0LT5kaXNrKTsKKyAgICAg
IHByb2JlX2NyeXB0b2Rpc2tfdXVpZCAobGlzdC0+ZGlzaywgYXR0ZW1wdHMpOwogICAgICAgdG1w
ID0gbGlzdC0+bmV4dDsKICAgICAgIGZyZWUgKGxpc3QpOwogICAgICAgbGlzdCA9IHRtcDsKQEAg
LTUzMiw4ICs1MzIsOCBAQCBwcm9iZV9jcnlwdG9kaXNrX3V1aWQgKGdydWJfZGlza190IGRpc2sp
CiAJbG9hZF9jZmdfZiA9IGdydWJfdXRpbF9mb3BlbiAobG9hZF9jZmcsICJ3YiIpOwogICAgICAg
aGF2ZV9sb2FkX2NmZyA9IDE7CiAKLSAgICAgIGZwcmludGYgKGxvYWRfY2ZnX2YsICJjcnlwdG9t
b3VudCAtdSAlc1xuIiwKLQkgICAgICB1dWlkKTsKKyAgICAgIGZwcmludGYgKGxvYWRfY2ZnX2Ys
ICJjcnlwdG9tb3VudCAtdSAlcyAtdCAldVxuIiwKKyAgICAgICAgICAgICAgIHV1aWQsIGF0dGVt
cHRzKTsKICAgICB9CiB9CiAKQEAgLTE1MzEsNyArMTUzMSw3IEBAIG1haW4gKGludCBhcmdjLCBj
aGFyICphcmd2W10pCiAgICAgICBpZiAoY29uZmlnLmlzX2NyeXB0b2Rpc2tfZW5hYmxlZCkKIAl7
CiAJICBpZiAoZ3J1Yl9kZXYtPmRpc2spCi0JICAgIHByb2JlX2NyeXB0b2Rpc2tfdXVpZCAoZ3J1
Yl9kZXYtPmRpc2spOworCSAgICBwcm9iZV9jcnlwdG9kaXNrX3V1aWQgKGdydWJfZGV2LT5kaXNr
LCBjb25maWcuY3J5cHRvZGlza19hdHRlbXB0cyk7CiAKIAkgIGZvciAoY3VyZHJpdmUgPSBncnVi
X2RyaXZlcyArIDE7ICpjdXJkcml2ZTsgY3VyZHJpdmUrKykKIAkgICAgewpAQCAtMTUzOSw3ICsx
NTM5LDcgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAkgICAgICBpZiAoIWRldikK
IAkJY29udGludWU7CiAJICAgICAgaWYgKGRldi0+ZGlzaykKLQkJcHJvYmVfY3J5cHRvZGlza191
dWlkIChkZXYtPmRpc2spOworCQlwcm9iZV9jcnlwdG9kaXNrX3V1aWQgKGRldi0+ZGlzaywgY29u
ZmlnLmNyeXB0b2Rpc2tfYXR0ZW1wdHMpOwogCSAgICAgIGdydWJfZGV2aWNlX2Nsb3NlIChkZXYp
OwogCSAgICB9CiAJfQo=
--000000000000cd9fe9058c1ea428--

