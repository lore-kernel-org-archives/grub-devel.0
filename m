Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4UlW-0000xg-7f
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 02:50:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4UlS-0000ww-DA
	for grub-devel@gnu.org; Thu, 14 May 2009 02:49:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4UlN-0000vs-U9
	for grub-devel@gnu.org; Thu, 14 May 2009 02:49:57 -0400
Received: from [199.232.76.173] (port=42987 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4UlN-0000vp-OR
	for grub-devel@gnu.org; Thu, 14 May 2009 02:49:53 -0400
Received: from mx20.gnu.org ([199.232.41.8]:45195)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1M4UlN-0001VX-62
	for grub-devel@gnu.org; Thu, 14 May 2009 02:49:53 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M4UlM-0004zn-Ai
	for grub-devel@gnu.org; Thu, 14 May 2009 02:49:52 -0400
Received: by ewy6 with SMTP id 6so1412074ewy.42
	for <grub-devel@gnu.org>; Wed, 13 May 2009 23:49:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=Ne/lYX5TAgVEfp1eA42gZwLfrtfiekJsVWnQ+RiT7Pc=;
	b=vT3cmQMeWMAd2CSN5gZSOqEEzCyAs50+xwMLbUy8SjGvV8hkMSWcAxPBLCHPbHD6rw
	6WUxDv+Divjk6nOMauXXuP5bqq9w4A/kE99dIdQThRr+V0wdW0cWmJ8yHK6iK0NSzxSw
	e6ixh5I/rwDTJLD14E7tNkQHOfv+D4M1gtCt4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=hZY3WlbSrgpOuIy9oz+MxcuJOh/KYzLka73RaXI4HzWzXBKDSnBMQC4KqWn82XGDGy
	T/ZKHR4s4c78mPvbCA/uRI8BUewsWbjy4G4HZkOxjs6iH50Pn/i30eQ+qgRBs5LAKbr+
	8FX0tB2v5BIqULirmnHMOFDQpiulSJjnyFE5c=
MIME-Version: 1.0
Received: by 10.211.195.13 with SMTP id x13mr2274672ebp.75.1242283790820; Wed, 
	13 May 2009 23:49:50 -0700 (PDT)
In-Reply-To: <1242265918.21129.27.camel@mj>
References: <49E3E0FB.1070907@verizon.net> <1241384352.2442.133.camel@ct>
	<1241393832.6586.35.camel@accesodirecto.casa>
	<1241409431.26483.33.camel@mj>
	<1241635288.4535.6.camel@accesodirecto.casa>
	<d7ead6de0905090217v4f25719dqb3adeec8a0e21e30@mail.gmail.com>
	<1241875621.22837.24.camel@accesodirecto.casa>
	<d7ead6de0905090704r6ecf8901xdd25ed6d22cab60c@mail.gmail.com>
	<1241883761.22837.97.camel@accesodirecto.casa>
	<1242265918.21129.27.camel@mj>
Date: Thu, 14 May 2009 08:49:50 +0200
Message-ID: <d7ead6de0905132349g3fcee9e1ja0e432e6a7be5252@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174bee700fe7550469d9bcdf
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Thu, 14 May 2009 06:49:58 -0000

--0015174bee700fe7550469d9bcdf
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello, I had two clear oppositions which weren't resolved. I don't
believe that merge patches screwing up the pendin oppositions is a
good practice. The opposition about declaration is based on another
handlers how it is used accross grub. Opposition about calling
biosdisk is technically relevant. Or perhaps I should start committing
anything without discussion?
Here is a fix patch. Could I commit it even if there will be oppositions?

On Thu, May 14, 2009 at 3:51 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Sat, 2009-05-09 at 17:42 +0200, Javier Mart=EDn wrote:
>
>> OK, I have a good feeling about this version of the patch. Most
>> importantly, it still works!!
>
> I have committed your patch after a cleanup. =A0My changes were following=
:
>
> grub_drivemap_int13_handler_base and grub_drivemap_int13_handler have
> been merged.
>
> grub_drivemap_int13_oldhandler points directly to the ljmp argument
> (other GRUB sources do it too, jump look for 0xea).
>
> %si is not used anymore.
>
> Tabs are used consistently in drivemap_int13h.S
>
> Many variables have been renamed.
>
> Constants have been brought to the top level and marked as such.
>
> Logic in uninstall_int13_handler() has been fixed.
>
Which logic fix?
Other than variable rename it seems to be identical to Javier Mart=EDn's pa=
tch
> Some messages have been clarified. =A0In particularly, biosdisk is called
> osdisk now, as it's what the OS sees.
> =A0I was thinking of "payload" or
> "loadee" as more generic terms, but it can be confusing to the users.
>
> My check for drivemap with no arguments was wrong, fixed now.
>
> Added missing line ends in all outputs.
>
> Removed INT13H_REBASE and INT13H_TONEWADDR, as they were used only once.
>
> Comments have been improved.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

--0015174bee700fe7550469d9bcdf
Content-Type: text/x-patch; charset=US-ASCII; name="mapfix.diff"
Content-Disposition: attachment; filename="mapfix.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fup3mu6m0

SW5kZXg6IGNvbW1hbmRzL2kzODYvcGMvZHJpdmVtYXAuYwo9PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09Ci0tLSBjb21tYW5k
cy9pMzg2L3BjL2RyaXZlbWFwLmMJKHJldmlzaW9uIDIyMTMpCisrKyBjb21tYW5kcy9pMzg2L3Bj
L2RyaXZlbWFwLmMJKHdvcmtpbmcgY29weSkKQEAgLTU1LDEwICs1NSwxMCBAQAogCiAvKiBUaGUg
YXNzZW1ibHkgZnVuY3Rpb24gdG8gcmVwbGFjZSB0aGUgb2xkIElOVDEzaCBoYW5kbGVyLiBJdCBk
b2VzIG5vdCBmb2xsb3cKICAgIGFueSBDIGNhbGxzcGVjcyBhbmQgcmV0dXJucyB3aXRoIElSRVQu
ICAqLwotZXh0ZXJuIGNvbnN0IHZvaWQgZ3J1Yl9kcml2ZW1hcF9oYW5kbGVyOworZXh0ZXJuIGNv
bnN0IGNoYXIgZ3J1Yl9kcml2ZW1hcF9oYW5kbGVyW107CiAKIC8qIFN0YXJ0IG9mIHRoZSBkcml2
ZSBtYXBwaW5ncyBhcmVhIChzcGFjZSByZXNlcnZlZCBhdCBydW50aW1lKS4gICovCi1leHRlcm4g
Y29uc3Qgdm9pZCBncnViX2RyaXZlbWFwX21hcHN0YXJ0OworZXh0ZXJuIGNvbnN0IGNoYXIgZ3J1
Yl9kcml2ZW1hcF9tYXBzdGFydFtdOwogCiB0eXBlZGVmIHN0cnVjdCBkcml2ZW1hcF9ub2RlCiB7
CkBAIC03NCw3ICs3NCw3IEBACiB9IGludDEzbWFwX25vZGVfdDsKIAogI2RlZmluZSBJTlQxM0hf
T0ZGU0VUKHgpIFwKLQkoKChncnViX3VpbnQ4X3QgKikoeCkpIC0gKChncnViX3VpbnQ4X3QgKikm
Z3J1Yl9kcml2ZW1hcF9oYW5kbGVyKSkKKwkoKHgpIC0gKGdydWJfZHJpdmVtYXBfaGFuZGxlcikp
CiAKIHN0YXRpYyBkcml2ZW1hcF9ub2RlX3QgKm1hcF9oZWFkOwogc3RhdGljIHZvaWQgKmRyaXZl
bWFwX2hvb2s7CkBAIC0xNDQsMzEgKzE0NCw2IEBACiAgICAgfQogfQogCi0vKiBHaXZlbiBhIGRl
dmljZSBuYW1lLCByZXNvbHZlcyBpdHMgQklPUyBkaXNrIG51bWJlciBhbmQgc3RvcmVzIGl0IGlu
IHRoZQotICAgcGFzc2VkIGxvY2F0aW9uLCB3aGljaCBzaG91bGQgb25seSBiZSB0cnVzdGVkIGlm
IEVSUl9OT05FIGlzIHJldHVybmVkLiAgKi8KLXN0YXRpYyBncnViX2Vycl90Ci1wYXJzZV9iaW9z
ZGlzayAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl91aW50OF90ICpkaXNrbnVtKQotewotICBncnVi
X2Rpc2tfdCBkaXNrOwotICAvKiBTa2lwIHRoZSBmaXJzdCAoIGluIChoZDApIC0gZGlza19vcGVu
IHdhbnRzIGp1c3QgdGhlIG5hbWUuICAqLwotICBpZiAoKm5hbWUgPT0gJygnKQotICAgIG5hbWUr
KzsKLQotICBkaXNrID0gZ3J1Yl9kaXNrX29wZW4gKG5hbWUpOwotICBpZiAoISBkaXNrKQotICAg
IHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9VTktOT1dOX0RFVklDRSwgInVua25vd24gZGV2
aWNlIFwiJXNcIiIsCi0JCSAgICAgICBuYW1lKTsKLSAgY29uc3QgZW51bSBncnViX2Rpc2tfZGV2
X2lkIGlkID0gZGlzay0+ZGV2LT5pZDsKLSAgLyogVGhlIGZvbGxvd2luZyBhc3NpZ25tZW50IGlz
IG9ubHkgc291bmQgaWYgdGhlIGRldmljZSBpcyBpbmRlZWQgYQotICAgICBiaW9zZGlzay4gIFRo
ZSBjYWxsZXIgbXVzdCBjaGVjayB0aGUgcmV0dXJuIHZhbHVlLiAgKi8KLSAgaWYgKGRpc2tudW0p
Ci0gICAgKmRpc2tudW0gPSBkaXNrLT5pZDsKLSAgZ3J1Yl9kaXNrX2Nsb3NlIChkaXNrKTsKLSAg
aWYgKGlkICE9IEdSVUJfRElTS19ERVZJQ0VfQklPU0RJU0tfSUQpCi0gICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsICIlcyBpcyBub3QgYSBCSU9TIGRpc2siLCBuYW1l
KTsKLSAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Ci19Ci0KIC8qIEdpdmVuIGEgQklPUyBkaXNrIG51
bWJlciwgcmV0dXJucyBpdHMgR1JVQiBkZXZpY2UgbmFtZSBpZiBpdCBleGlzdHMuCiAgICBJZiB0
aGUgY2FsbCBzdWNjZWVkcywgdGhlIHJlc3VsdGluZyBkZXZpY2Ugc3RyaW5nIG11c3QgYmUgZnJl
ZWQuCiAgICBGb3Igbm9uZXhpc3RpbmcgQklPUyBkaXNrIG51bWJlcnMsIHRoaXMgZnVuY3Rpb24g
cmV0dXJucwpAQCAtMjg3LDE3ICsyNjIsMTQgQEAKICAgaWYgKGFyZ2MgIT0gMikKICAgICByZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAidHdvIGFyZ3VtZW50cyByZXF1
aXJlZCIpOwogCi0gIGVyciA9IHBhcnNlX2Jpb3NkaXNrIChhcmdzWzBdLCAmbWFwZnJvbSk7Cisg
IGVyciA9IHRyeXBhcnNlX2Rpc2tzdHJpbmcgKGFyZ3NbMF0sICZtYXBmcm9tKTsKICAgaWYgKGVy
ciAhPSBHUlVCX0VSUl9OT05FKQogICAgIHJldHVybiBlcnI7CiAKICAgLyogV2hlbiBzd2FwcGlu
ZyB3ZSByZXF1aXJlIGJvdGggZGV2aWNlcyB0byBiZSBCSU9TIGRpc2tzLCBidXQgd2hlbgogICAg
ICBwZXJmb3JtaW5nIGRpcmVjdCBtYXBwaW5ncyB3ZSBvbmx5IHJlcXVpcmUgdGhlIDJuZCBhcmd1
bWVudCB0byBsb29rCiAgICAgIGxpa2UgYSBCSU9TIGRpc2sgaW4gb3JkZXIgdG8gcmVzb2x2ZSBp
dCBpbnRvIGEgQklPUyBkaXNrIG51bWJlci4gICovCi0gIGlmIChjbWQtPnN0YXRlW09QVElEWF9T
V0FQXS5zZXQpCi0gICAgZXJyID0gcGFyc2VfYmlvc2Rpc2sgKGFyZ3NbMV0sICZtYXB0byk7Ci0g
IGVsc2UKLSAgICBlcnIgPSB0cnlwYXJzZV9kaXNrc3RyaW5nIChhcmdzWzFdLCAmbWFwdG8pOwor
ICBlcnIgPSB0cnlwYXJzZV9kaXNrc3RyaW5nIChhcmdzWzFdLCAmbWFwdG8pOwogICBpZiAoZXJy
ICE9IEdSVUJfRVJSX05PTkUpCiAgICAgcmV0dXJuIGVycjsKIApAQCAtMzY0LDcgKzMzNiw3IEBA
CiAKICAgLyogRmluZCBhIHJtb2RlLXNlZ21lbnQtYWxpZ25lZCB6b25lIGluIGNvbnZlbnRpb25h
bCBtZW1vcnkgYmlnCiAgICAgIGVub3VnaCB0byBob2xkIHRoZSBoYW5kbGVyIGFuZCBpdHMgZGF0
YS4gICovCi0gIHRvdGFsX3NpemUgPSBJTlQxM0hfT0ZGU0VUICgmZ3J1Yl9kcml2ZW1hcF9tYXBz
dGFydCkKKyAgdG90YWxfc2l6ZSA9IElOVDEzSF9PRkZTRVQgKGdydWJfZHJpdmVtYXBfbWFwc3Rh
cnQpCiAgICAgKyAoZW50cmllcyArIDEpICogc2l6ZW9mIChpbnQxM21hcF9ub2RlX3QpOwogICBn
cnViX2RwcmludGYgKE1PRE5BTUUsICJQYXlsb2FkIGlzICV1IGJ5dGVzIGxvbmdcbiIsIHRvdGFs
X3NpemUpOwogICBoYW5kbGVyX2Jhc2UgPSBncnViX21tYXBfbWFsaWduX2FuZF9yZWdpc3RlciAo
MTYsIHRvdGFsX3NpemUsCkBAIC0zNzgsMTMgKzM1MCwxMyBAQAogICAvKiBDb3B5IGludDEzaCBo
YW5kbGVyIGJ1bmRsZSB0byByZXNlcnZlZCBhcmVhLiAgKi8KICAgZ3J1Yl9kcHJpbnRmIChNT0RO
QU1FLCAiUmVzZXJ2ZWQgbWVtb3J5IGF0ICVwLCBjb3B5aW5nIGhhbmRsZXJcbiIsCiAJCWhhbmRs
ZXJfYmFzZSk7Ci0gIGdydWJfbWVtY3B5IChoYW5kbGVyX2Jhc2UsICZncnViX2RyaXZlbWFwX2hh
bmRsZXIsCi0JICAgICAgIElOVDEzSF9PRkZTRVQgKCZncnViX2RyaXZlbWFwX21hcHN0YXJ0KSk7
CisgIGdydWJfbWVtY3B5IChoYW5kbGVyX2Jhc2UsIGdydWJfZHJpdmVtYXBfaGFuZGxlciwKKwkg
ICAgICAgSU5UMTNIX09GRlNFVCAoZ3J1Yl9kcml2ZW1hcF9tYXBzdGFydCkpOwogCiAgIC8qIENv
cHkgdGhlIG1hcHBpbmdzIHRvIHRoZSByZXNlcnZlZCBhcmVhLiAgKi8KICAgY3VyZW50cnkgPSBt
YXBfaGVhZDsKICAgaGFuZGxlcl9tYXAgPSAoaW50MTNtYXBfbm9kZV90ICopIChoYW5kbGVyX2Jh
c2UgKwotCQkJCSAgICAgSU5UMTNIX09GRlNFVCAoJmdydWJfZHJpdmVtYXBfbWFwc3RhcnQpKTsK
KwkJCQkgICAgIElOVDEzSF9PRkZTRVQgKGdydWJfZHJpdmVtYXBfbWFwc3RhcnQpKTsKICAgZ3J1
Yl9kcHJpbnRmIChNT0ROQU1FLCAiVGFyZ2V0IG1hcCBhdCAlcCwgY29weWluZyBtYXBwaW5nc1xu
IiwgaGFuZGxlcl9tYXApOwogICBmb3IgKGkgPSAwOyBpIDwgZW50cmllczsgKytpLCBjdXJlbnRy
eSA9IGN1cmVudHJ5LT5uZXh0KQogICAgIHsK
--0015174bee700fe7550469d9bcdf--


