Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLqkE-0001re-V0
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2009 23:44:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLqkC-0001oU-3N
	for grub-devel@gnu.org; Tue, 30 Jun 2009 23:44:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLqk7-0001kr-Fp
	for grub-devel@gnu.org; Tue, 30 Jun 2009 23:44:23 -0400
Received: from [199.232.76.173] (port=37769 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLqk7-0001kV-51
	for grub-devel@gnu.org; Tue, 30 Jun 2009 23:44:19 -0400
Received: from mail-gx0-f211.google.com ([209.85.217.211]:47283)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MLqk6-0005wr-LK
	for grub-devel@gnu.org; Tue, 30 Jun 2009 23:44:18 -0400
Received: by gxk7 with SMTP id 7so1008635gxk.18
	for <grub-devel@gnu.org>; Tue, 30 Jun 2009 20:44:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/oX4P+FGDIOE+qcuqyw17fN3eG+zS+fe1G8wXQZbBcM=;
	b=DF6iTQUcQT3zvbz0fnSkoIycfTF0cID4uahchPd10z+gXAPhLvHjkw0U5gNnaYoCZc
	+1snAv1Kc7Rym1WrJFxLD0UeO2CjfO8ka/EH3+y3jYsaDzZYwIOiLTbZaLsOQsTcWXZ4
	0kwu8wmdvyNoc5rr8mtEoLxncKL6hiCAva89g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=KZ/1tsVBK8OtLz16XqkhDCZBxJ+H6Qv7xkSFrG7HXKdz340E7uGbd5o2ken+4BQQgs
	JkqDlCA3IUCC3yyWRwar7gqvQuGMCIpI1KPPw5wRbeW1TxdQpim4sVy/Ls5JpXxLCIAm
	vJoopKVyHnw3q/redDGImsXN+rGwhCmF5D6jo=
MIME-Version: 1.0
Received: by 10.90.86.9 with SMTP id j9mr7884473agb.46.1246419857642; Tue, 30 
	Jun 2009 20:44:17 -0700 (PDT)
In-Reply-To: <20090701003502.25373.82948.stgit@mj.roinet.com>
References: <20090701003502.25373.82948.stgit@mj.roinet.com>
Date: Wed, 1 Jul 2009 11:44:17 +0800
Message-ID: <ca0f59980906302044n7bdc8610uc9408b81d3d0a5b4@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 1/3] Improve genmoddep.awk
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
X-List-Received-Date: Wed, 01 Jul 2009 03:44:24 -0000

Hi,

Perhaps you could also take a look at my previous patch

[PATCH] Use symbol database to maintain module dependence

It add a program grub-symdb to maintain symbol database and therefore
eliminate def- and unf- files, it also allows incremental build.

On Wed, Jul 1, 2009 at 8:35 AM, Pavel Roskin<proski@gnu.org> wrote:
> Avoid pipeline in its invocation. =A0It's hard to get the result of a
> pipeline reliably. =A0Eliminate the need in "und-*" files by caching and
> postprocessing undefined symbols.
>
> ChangeLog:
>
> =A0 =A0 =A0 =A0* Makefile.in: Invoke genmoddep.awk without any pipelines.
> =A0 =A0 =A0 =A0Eliminate UNDSYMFILES.
> =A0 =A0 =A0 =A0* genmk.rb: Write undefined symbols to the same files as d=
efined
> =A0 =A0 =A0 =A0symbols.
> =A0 =A0 =A0 =A0* genmoddep.awk: Process only files from the command line,
> =A0 =A0 =A0 =A0recognize defined symbols by the number of records. =A0Sav=
e
> =A0 =A0 =A0 =A0undefined symbols in a table, process them later. =A0Outpu=
t to the
> =A0 =A0 =A0 =A0file specified by the MODDEP environment variable. =A0Repo=
rt all
> =A0 =A0 =A0 =A0undefined symbols.
> ---
>
> =A0Makefile.in =A0 | =A0 =A06 ++----
> =A0genmk.rb =A0 =A0 =A0| =A0 17 ++++++-----------
> =A0genmoddep.awk | =A0 39 ++++++++++++++++++++++++---------------
> =A03 files changed, 32 insertions(+), 30 deletions(-)
>
> diff --git a/Makefile.in b/Makefile.in
> index f82566a..e6be9c4 100644
> --- a/Makefile.in
> +++ b/Makefile.in
> @@ -148,10 +148,8 @@ include $(srcdir)/conf/$(target_cpu)-$(platform).mk
>
> =A0CLEANFILES +=3D $(pkglib_DATA) $(pkgdata_DATA)
> =A0pkglib_DATA +=3D moddep.lst command.lst fs.lst partmap.lst parttool.ls=
t handler.lst
> -moddep.lst: $(DEFSYMFILES) $(UNDSYMFILES) genmoddep.awk
> - =A0 =A0 =A0 cat $(DEFSYMFILES) /dev/null \
> - =A0 =A0 =A0 =A0 | $(AWK) -f $(srcdir)/genmoddep.awk $(UNDSYMFILES) > $@=
 \
> - =A0 =A0 =A0 =A0 || (rm -f $@; exit 1)
> +moddep.lst: $(DEFSYMFILES) genmoddep.awk
> + =A0 =A0 =A0 MODDEP=3D$@ $(AWK) -f $(srcdir)/genmoddep.awk $(DEFSYMFILES=
)
>
> =A0command.lst: $(COMMANDFILES)
> =A0 =A0 =A0 =A0cat $^ /dev/null | sort > $@
> diff --git a/genmk.rb b/genmk.rb
> index e3866c1..2883362 100644
> --- a/genmk.rb
> +++ b/genmk.rb
> @@ -110,17 +110,15 @@ class PModule
> =A0 =A0 mod_src =3D 'mod-' + @name.suffix('c')
> =A0 =A0 mod_obj =3D mod_src.suffix('o')
> =A0 =A0 defsym =3D 'def-' + @name.suffix('lst')
> - =A0 =A0undsym =3D 'und-' + @name.suffix('lst')
> =A0 =A0 mod_name =3D File.basename(@name, '.mod')
> =A0 =A0 symbolic_name =3D mod_name.sub(/\.[^\.]*$/, '')
>
> - =A0 =A0"CLEANFILES +=3D #{@name} #{mod_obj} #{mod_src} #{pre_obj} #{obj=
s_str} #{undsym}
> + =A0 =A0"CLEANFILES +=3D #{@name} #{mod_obj} #{mod_src} #{pre_obj} #{obj=
s_str}
> =A0ifneq ($(#{prefix}_EXPORTS),no)
> =A0CLEANFILES +=3D #{defsym}
> =A0DEFSYMFILES +=3D #{defsym}
> =A0endif
> =A0MOSTLYCLEANFILES +=3D #{deps_str}
> -UNDSYMFILES +=3D #{undsym}
>
> =A0ifneq ($(TARGET_APPLE_CC),1)
> =A0#{@name}: #{pre_obj} #{mod_obj} $(TARGET_OBJ2ELF)
> @@ -148,19 +146,16 @@ endif
> =A0 =A0 =A0 =A0sh $(srcdir)/genmodsrc.sh '#{mod_name}' $< > $@ || (rm -f =
$@; exit 1)
>
> =A0ifneq ($(#{prefix}_EXPORTS),no)
> -ifneq ($(TARGET_APPLE_CC),1)
> =A0#{defsym}: #{pre_obj}
> - =A0 =A0 =A0 $(NM) -g --defined-only -P -p $< | sed 's/^\\([^ ]*\\).*/\\=
1 #{mod_name}/' > $@
> + =A0 =A0 =A0 echo '#{mod_name}' > $@
> + =A0 =A0 =A0 $(NM) -u -P -p $< | cut -f1 -d' ' >> $@
> +ifneq ($(TARGET_APPLE_CC),1)
> + =A0 =A0 =A0 $(NM) -g --defined-only -P -p $< | sed 's/^\\([^ ]*\\).*/\\=
1 #{mod_name}/' >> $@
> =A0else
> -#{defsym}: #{pre_obj}
> - =A0 =A0 =A0 $(NM) -g -P -p $< | grep -E '^[a-zA-Z0-9_]* [TDS]' =A0| sed=
 's/^\\([^ ]*\\).*/\\1 #{mod_name}/' > $@
> + =A0 =A0 =A0 $(NM) -g -P -p $< | grep -E '^[a-zA-Z0-9_]* [TDS]' =A0| sed=
 's/^\\([^ ]*\\).*/\\1 #{mod_name}/' >> $@
> =A0endif
> =A0endif
>
> -#{undsym}: #{pre_obj}
> - =A0 =A0 =A0 echo '#{mod_name}' > $@
> - =A0 =A0 =A0 $(NM) -u -P -p $< | cut -f1 -d' ' >> $@
> -
> =A0" + objs.collect_with_index do |obj, i|
> =A0 =A0 =A0 src =3D sources[i]
> =A0 =A0 =A0 fake_obj =3D File.basename(src).suffix('o')
> diff --git a/genmoddep.awk b/genmoddep.awk
> index f7f085e..db8e07e 100644
> --- a/genmoddep.awk
> +++ b/genmoddep.awk
> @@ -11,11 +11,14 @@
> =A0# even the implied warranty of MERCHANTABILITY or FITNESS FOR A
> =A0# PARTICULAR PURPOSE.
>
> -# Read defined symbols from stdin.
> -BEGIN {
> - =A0while (getline <"/dev/stdin") {
> - =A0 =A0symtab[$1] =3D $2
> - =A0}
> +# This program processes lists of defined and undefined symbols given on
> +# the command line. =A0The output filename is determined by the MODDEP
> +# environment variable.
> +
> +# Each defined symbol is followed by the module name.
> +NF =3D=3D 2 {
> + =A0symtab[$1] =3D $2
> + =A0next
> =A0}
>
> =A0# The first line contains a module name.
> @@ -25,19 +28,25 @@ FNR =3D=3D 1 {
> =A0};
>
> =A0# The rest is undefined symbols.
> -{
> - =A0if ($1 in symtab) {
> - =A0 =A0modtab[module] =3D modtab[module] " " symtab[$1];
> - =A0}
> - =A0else {
> - =A0 =A0printf "%s in %s is not defined\n", $1, module >"/dev/stderr";
> - =A0 =A0error++;
> - =A0 =A0exit;
> - =A0}
> +NF =3D=3D 1 {
> + =A0undtab[$1] =3D undtab[$1] " " module
> =A0}
>
> =A0# Output the result.
> =A0END {
> + =A0for (sym in undtab) {
> + =A0 =A0if (sym in symtab) {
> + =A0 =A0 =A0split(undtab[sym], mods, " ");
> + =A0 =A0 =A0for (i in mods) {
> + =A0 =A0 =A0 =A0modtab[mods[i]] =3D modtab[mods[i]] " " symtab[sym];
> + =A0 =A0 =A0}
> + =A0 =A0}
> + =A0 =A0else {
> + =A0 =A0 =A0printf "Symbol \"%s\" is not defined in modules:%s\n", sym, =
undtab[sym] >"/dev/stderr";
> + =A0 =A0 =A0error =3D 1;
> + =A0 =A0}
> + =A0}
> +
> =A0 if (error =3D=3D 1)
> =A0 =A0 exit 1;
>
> @@ -57,6 +66,6 @@ END {
> =A0 =A0 for (depmod in uniqmods) {
> =A0 =A0 =A0 modlist =3D modlist " " depmod;
> =A0 =A0 }
> - =A0 =A0printf "%s:%s\n", mod, modlist;
> + =A0 =A0printf "%s:%s\n", mod, modlist >ENVIRON["MODDEP"];
> =A0 }
> =A0}
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


